conda activate beast2
export LD_LIBRARY_PATH=/home/bdemedeiros/software/miniconda3/envs/beast2/lib:$LD_LIBRARY_PATH

TREES=Diptera_with_rogues_and_hard_constraints.trees

./beast/bin/treeannotator -burnin 50 -height median \
    $TREES Diptera_with_rogues_and_hard_constraints.MCC.tre

./beast/bin/logcombiner -log $TREES -burnin 50 -resample 10000000 \
    -o Diptera_with_rogues_and_hard_constraints.posterior_100.trees
