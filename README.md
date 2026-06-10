1) i creates configuration for two repositories a create then through tofu apply
2) i added ruleset for repo 1 v github GUI, then i add same rulesets to opentofu, plan did not refresh ruleset object because it was not in state file yet,  trying to apply failed as expected (it tried to add ruleset) - name must be unique. Ways to solve this:
   1) delete ruleset in github GUI. Then state file will align actual state in github
   2) with import block?