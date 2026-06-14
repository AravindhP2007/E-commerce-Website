$(document).ready(function () {
    $(document).on('click', '.add-to-cart', function () {
        var productId = $(this).data('id');

        $.ajax({
            url: 'php/add_to_cart.php',
            type: 'POST',
            data: { product_id: productId },
            dataType: 'json',
            success: function (res) {
                if (res.status === 'success') {
                    showAlert('success', res.message);
                    updateCartBadge();
                } else {
                    if (res.message === 'Please login first') {
                        window.location.href = 'user_login.html';
                    } else {
                        showAlert('error', res.message);
                    }
                }
            },
            error: function () {
                showAlert('error', 'Something went wrong. Please try again.');
            }
        });
    });

    function updateCartBadge() {
        $.ajax({
            url: 'php/get_cart.php',
            type: 'GET',
            dataType: 'json',
            success: function (res) {
                if (res.status === 'success' && res.cart) {
                    var count = res.cart.reduce(function (sum, item) {
                        return sum + parseInt(item.quantity);
                    }, 0);
                    $('.badge').text(count);
                }
            }
        });
    }

    updateCartBadge();

    function showAlert(type, message) {
        var alertClass = type === 'success' ? 'alert-success' : 'alert-error';
        var html = '<div class="alert ' + alertClass + '">' + message + '</div>';
        var $alert = $(html);
        $('body').prepend($alert);
        $alert.css({
            position: 'fixed',
            top: '20px',
            right: '20px',
            'z-index': 9999,
            'max-width': '350px',
            'box-shadow': '0 4px 15px rgba(0,0,0,0.15)'
        });
        setTimeout(function () {
            $alert.fadeOut(function () { $(this).remove(); });
        }, 3000);
    }

    $(document).on('submit', '.login-form', function (e) {
        e.preventDefault();
        var $form = $(this);
        var url = $form.attr('action');
        var formData = $form.serialize();

        $.ajax({
            url: url,
            type: 'POST',
            data: formData,
            dataType: 'json',
            success: function (res) {
                if (res.status === 'success') {
                    showAlert('success', res.message);
                    setTimeout(function () {
                        window.location.href = 'index.html';
                    }, 1000);
                } else {
                    showAlert('error', res.message);
                }
            },
            error: function () {
                showAlert('error', 'Something went wrong.');
            }
        });
    });

    $(document).on('submit', '.contact-form', function (e) {
        e.preventDefault();
        var $form = $(this);

        $.ajax({
            url: 'php/submit_contact.php',
            type: 'POST',
            data: $form.serialize(),
            dataType: 'json',
            success: function (res) {
                if (res.status === 'success') {
                    showAlert('success', res.message);
                    $form[0].reset();
                } else {
                    showAlert('error', res.message);
                }
            },
            error: function () {
                showAlert('error', 'Something went wrong.');
            }
        });
    });

    $(document).on('change', '.qty-input', function () {
        var cartId = $(this).data('id');
        var qty = $(this).val();

        $.ajax({
            url: 'php/update_cart.php',
            type: 'POST',
            data: { cart_id: cartId, quantity: qty },
            dataType: 'json',
            success: function (res) {
                if (res.status === 'success') {
                    location.reload();
                } else {
                    showAlert('error', res.message);
                }
            }
        });
    });

    $(document).on('click', '.remove-item', function () {
        if (!confirm('Remove this item from cart?')) return;
        var cartId = $(this).data('id');

        $.ajax({
            url: 'php/remove_from_cart.php',
            type: 'POST',
            data: { cart_id: cartId },
            dataType: 'json',
            success: function (res) {
                if (res.status === 'success') {
                    showAlert('success', res.message);
                    location.reload();
                } else {
                    showAlert('error', res.message);
                }
            }
        });
    });

    $(document).on('click', '.category-btn', function () {
        $('.category-btn').removeClass('active');
        $(this).addClass('active');
        var category = $(this).data('category');

        if (category === 'all') {
            $('.product-card').show();
        } else {
            $('.product-card').hide();
            $('.product-card[data-category="' + category + '"]').show();
        }
    });

    updateAuthLinks();
    function updateAuthLinks() {
        $.ajax({
            url: 'php/user_status.php',
            type: 'GET',
            dataType: 'json',
            success: function (res) {
                if (res.logged_in) {
                    $('.auth-links').html(
                        '<span style="color:#fff;margin-right:10px;"><i class="fas fa-user"></i> ' + res.name + '</span>' +
                        '<a href="php/logout.php"><i class="fas fa-sign-out-alt"></i> Logout</a>' +
                        '<a href="admin/login.html"><i class="fas fa-shield-alt"></i> Admin</a>'
                    );
                }
            }
        });
    }
});
