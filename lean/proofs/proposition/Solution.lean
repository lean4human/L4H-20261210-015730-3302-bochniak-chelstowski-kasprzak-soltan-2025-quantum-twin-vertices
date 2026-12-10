-- trureturing-ref: 127a4c4469f9961df7d842b65d95551a569210a7
import Target
import D5.S3.Quantum.BochniakChelstowskiKasprzakSoltanQuantumTwins

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro hasTwins
  exact hasTwins D5.S3.Quantum.BochniakChelstowskiKasprzakSoltanQuantumTwins.result
