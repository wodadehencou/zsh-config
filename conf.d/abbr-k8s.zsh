# kubectl 缩写（从 fish abbr.fish 转换，session 缩写）
# $HOME 在定义时展开为绝对路径

abbr -S -q kdev="kubectl --kubeconfig $HOME/Workspace/k8s/env/dev.conf"
abbr -S -q devjd="kubectl --kubeconfig $HOME/Workspace/k8s/env/dev.conf -n test-jd"
abbr -S -q devcu="kubectl --kubeconfig $HOME/Workspace/k8s/env/dev.conf -n test-cu"
abbr -S -q devcu1="kubectl --kubeconfig $HOME/Workspace/k8s/env/dev.conf -n test-cu1"

abbr -S -q testjd="kubectl --kubeconfig $HOME/Workspace/k8s/env/test.conf -n test-env-jd"
abbr -S -q testcu="kubectl --kubeconfig $HOME/Workspace/k8s/env/test.conf -n test-env-cu"
abbr -S -q testcu1="kubectl --kubeconfig $HOME/Workspace/k8s/env/test.conf -n test-env-cu1"

abbr -S -q prejd="kubectl --kubeconfig $HOME/Workspace/k8s/env/pre.conf -n pre-env-jd"

abbr -S -q prodjd="kubectl --kubeconfig $HOME/Workspace/k8s/env/prod.conf -n prod-jd"
