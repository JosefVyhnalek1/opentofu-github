1) I creates configuration for two repositories a create then through tofu apply.
2) I added ruleset for repo 1 v github GUI, then i add same rulesets to opentofu, plan did not refresh ruleset object because it was not in state file yet,  trying to apply failed as expected (it tried to add ruleset) - name must be unique. Ways to solve this:
   1) Delete ruleset in github GUI. Then state file will align actual state in github
   2) With import block?
3) Then, when we run tofu plan, it start refreshing ruleset_one, too. Because it already exists in state file.
4) Then I add ruleset to repo 2 in GUI. Running tofu plan tried refresh just ruleset for repo 1. It did not know anything about ruleset in repo 2 which I created in GUI and no action was planned. It did not want to delete ruleset id n repo 2.