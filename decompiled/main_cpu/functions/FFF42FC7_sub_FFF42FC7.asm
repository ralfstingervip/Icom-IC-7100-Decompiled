; ============================================================================
; Function: sub_FFF42FC7
; Address:  0xFFF42FC7 - 0xFFF42FFB (size=52 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF5C62F (sub_FFF5C62F) [Code_Near_Call]
;   -> 0xFFF1B612 (sub_FFF1B612) [Code_Near_Call]
; ============================================================================

sub_FFF42FC7:
  ; XREF IN: 0xFFF01714(Data_Offset)
  FFF42FC7  FB52E4DA0000      mov.l   #byte_DAE4, r5  ; XREF OUT: 0x0000DAE4:byte_DAE4
  FFF42FCD  F15F01            bclr    #7, 1[r5].b
  FFF42FD0  F058              bclr    #0, [r5].b
  FFF42FD2  F059              bclr    #1, [r5].b
  FFF42FD4  FB4213D60000      mov.l   #byte_D613, r4  ; XREF OUT: 0x0000D613:byte_D613
  FFF42FDA  F84400            mov.b   #0, [r4]
  FFF42FDD  F05E              bclr    #6, [r5].b
  FFF42FDF  05509601          bsr.a   sub_FFF5C62F  ; XREF OUT: 0xFFF5C62F:sub_FFF5C62F
loc_FFF42FE3:
  ; XREF IN: 0xFFF42FF9(Code_Near_Jump)
  FFF42FE3  FB32B9D50000      mov.l   #byte_D5B9, r3  ; XREF OUT: 0x0000D5B9:byte_D5B9
  FFF42FE9  F83400            mov.b   #0, [r3]
  FFF42FEC  052686FD          bsr.a   sub_FFF1B612  ; XREF OUT: 0xFFF1B612:sub_FFF1B612
  FFF42FF0  FB4213D60000      mov.l   #byte_D613, r4  ; XREF OUT: 0x0000D613:byte_D613
  FFF42FF6  F84401            mov.b   #1, [r4]
  FFF42FF9  2EEA              bra.b   loc_FFF42FE3  ; XREF OUT: 0xFFF42FE3:loc_FFF42FE3
