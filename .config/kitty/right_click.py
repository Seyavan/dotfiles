from kittens.tui.handler import result_handler


def main(args):
    pass


@result_handler(no_ui=True)
def handle_result(args, answer, target_window_id, boss):
    win = boss.window_id_map.get(target_window_id)
    if win is not None:
        if win.text_for_selection():
            win.copy_to_clipboard()
            win.screen.clear_selection()
        else:
            boss.paste_from_clipboard()
