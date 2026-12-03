(function ($) {
    const newLabel = 'Start Test';

    const updateWelcomeButton = function () {
        const $button = $('#ls-button-next');
        if ($button.length && $button.text().trim() === 'Start survey') {
            $button.text(newLabel).attr('aria-label', newLabel);
        }
    };

    $(updateWelcomeButton);
    $(document).on('pjax:scriptcomplete', updateWelcomeButton);
})(jQuery);
