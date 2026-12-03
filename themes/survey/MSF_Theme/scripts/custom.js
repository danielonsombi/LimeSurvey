(function ($) {
    const newLabel = 'Start Quiz';

    const updateWelcomeButton = function () {
        const $button = $('#ls-button-next');
        const currentLabel = $button.text().trim();
        if ($button.length && ['Start survey', 'Start Test'].includes(currentLabel)) {
            $button.text(newLabel).attr('aria-label', newLabel);
        }
    };

    $(updateWelcomeButton);
    $(document).on('pjax:scriptcomplete', updateWelcomeButton);
})(jQuery);
