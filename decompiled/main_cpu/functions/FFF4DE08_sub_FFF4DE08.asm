; ============================================================================
; Function: sub_FFF4DE08
; Address:  0xFFF4DE08 - 0xFFF4DE11 (size=9 bytes, chunks=1)
; Callers (59):
;   <- 0xFFF118EE (sub_FFF118E9) [Code_Near_Jump]
;   <- 0xFFF11944 (sub_FFF110E6) [Code_Near_Call]
;   <- 0xFFF1197A (sub_FFF110E6) [Code_Near_Call]
;   <- 0xFFF11A1A (sub_FFF110E6) [Code_Near_Call]
;   <- 0xFFF156B4 (sub_FFF156A1) [Code_Near_Jump]
;   <- 0xFFF15C35 (sub_FFF15BE8) [Code_Near_Call]
;   <- 0xFFF16044 (sub_FFF15FF2) [Code_Near_Call]
;   <- 0xFFF161BB (sub_FFF1612A) [Code_Near_Call]
;   <- 0xFFF161FC (sub_FFF161C6) [Code_Near_Call]
;   <- 0xFFF1638D (sub_FFF1632A) [Code_Near_Call]
;   <- 0xFFF1656C (sub_FFF1653F) [Code_Near_Call]
;   <- 0xFFF165DF (sub_FFF16573) [Code_Near_Call]
;   <- 0xFFF1679A (sub_FFF16738) [Code_Near_Call]
;   <- 0xFFF16B21 (sub_FFF16AB2) [Code_Near_Call]
;   <- 0xFFF16B65 (sub_FFF16B2A) [Code_Near_Call]
;   <- 0xFFF16CEC (sub_FFF16C84) [Code_Near_Jump]
;   <- 0xFFF16EA5 (sub_FFF16D86) [Code_Near_Jump]
;   <- 0xFFF16F5D (sub_FFF16EA9) [Code_Near_Call]
;   <- 0xFFF16F87 (sub_FFF16F66) [Code_Near_Call]
;   <- 0xFFF23CA3 (sub_FFF23C03) [Code_Near_Call]
;   <- 0xFFF23D73 (sub_FFF23D59) [Code_Near_Jump]
;   <- 0xFFF23DA4 (sub_FFF23D86) [Code_Near_Jump]
;   <- 0xFFF23F8F (sub_FFF23F5B) [Code_Near_Call]
;   <- 0xFFF2400B (sub_FFF23FFD) [Code_Near_Call]
;   <- 0xFFF24098 (sub_FFF24089) [Code_Near_Call]
;   <- 0xFFF240FD (sub_FFF240BF) [Code_Near_Call]
;   <- 0xFFF2412B (sub_FFF24104) [Code_Near_Call]
;   <- 0xFFF24174 (sub_FFF2416A) [Code_Near_Call]
;   <- 0xFFF241AF (sub_FFF2418E) [Code_Near_Call]
;   <- 0xFFF241D0 (sub_FFF241B6) [Code_Near_Call]
;   <- 0xFFF241E5 (sub_FFF241DB) [Code_Near_Call]
;   <- 0xFFF241FF (sub_FFF241F5) [Code_Near_Call]
;   <- 0xFFF24219 (sub_FFF2420F) [Code_Near_Call]
;   <- 0xFFF24237 (sub_FFF24229) [Code_Near_Call]
;   <- 0xFFF24275 (sub_FFF2426B) [Code_Near_Call]
;   <- 0xFFF242C5 (sub_FFF2428F) [Code_Near_Call]
;   <- 0xFFF33EDF (sub_FFF33E95) [Code_Near_Call]
;   <- 0xFFF43DF1 (sub_FFF43DEA) [Code_Near_Call]
;   <- 0xFFF448D1 (sub_FFF448AD) [Code_Near_Call]
;   <- 0xFFF4497C (sub_FFF4490E) [Code_Near_Call]
;   <- 0xFFF47BDC (sub_FFF47B13) [Code_Near_Call]
;   <- 0xFFF48796 (sub_FFF4877B) [Code_Near_Call]
;   <- 0xFFF487BA (sub_FFF4877B) [Code_Near_Jump]
;   <- 0xFFF49BAD (sub_FFF499A6) [Code_Near_Call]
;   <- 0xFFF4CC73 (sub_FFF4CC5A) [Code_Near_Jump]
;   <- 0xFFF4E72B (sub_FFF4E6B0) [Code_Near_Call]
;   <- 0xFFF4E74E (sub_FFF4E732) [Code_Near_Jump]
;   <- 0xFFF4E76F (sub_FFF4E753) [Code_Near_Jump]
;   <- 0xFFF4E826 (sub_FFF4E774) [Code_Near_Call]
;   <- 0xFFF50BF7 (sub_FFF50BD4) [Code_Near_Jump]
;   ... (9 more callers)
; ============================================================================

sub_FFF4DE08:
  ; XREF IN: 0xFFF118EE(Code_Near_Jump), 0xFFF11944(Code_Near_Call), 0xFFF1197A(Code_Near_Call), 0xFFF11A1A(Code_Near_Call), 0xFFF156B4(Code_Near_Jump), 0xFFF15C35(Code_Near_Call), 0xFFF16044(Code_Near_Call), 0xFFF161BB(Code_Near_Call), ... (+51)
  FFF4DE08  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF4DE0E  F054              bset    #4, [r5].b
  FFF4DE10  02                rts
