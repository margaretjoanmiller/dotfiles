from ignis.widgets import Widget
from ignis.services.niri import NiriService, NiriWorkspace

niri = NiriService.get_default()


class WorkspaceButton(Widget.Button):
    def __init__(self, workspace: NiriWorkspace) -> None:
        super().__init__(
            css_classes=["workspace", "unset"],
            on_click=lambda x: workspace.switch_to(),
            halign="start",
            valign="center",
        )
        if workspace.is_active:
            self.add_css_class("active")


def scroll_workspaces(direction: str) -> None:
    current = [i.id for i in niri.workspaces if i.is_active][0]
    if direction == "up":
        target = current - 1
        niri.switch_to_workspace(target)
    else:
        target = current + 1
        if target == 11:
            return
        niri.switch_to_workspace(target)


class Workspaces(Widget.Box):
    def __init__(self):
        if niri.is_available:
            child = [
                Widget.EventBox(
                    on_scroll_up=lambda x: scroll_workspaces("up"),
                    on_scroll_down=lambda x: scroll_workspaces("down"),
                    css_classes=["workspaces"],
                    child=niri.bind_many(
                        ["workspaces"],
                        transform=lambda workspaces, *_: [
                            WorkspaceButton(i) for i in workspaces
                        ],
                    ),
                )
            ]
        else:
            child = []
        super().__init__(child=child)
