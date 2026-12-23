; ============================================================================
; Function: sub_FFF345EB
; Address:  0xFFF345EB - 0xFFF34613 (size=40 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF38ADC (sub_FFF38ADC) [Code_Near_Jump]
; Callees (2):
;   -> 0xFFF10F6D (sub_FFF10F6D) [Code_Near_Jump]
;   -> 0xFFF10FAE (sub_FFF10FAE) [Code_Near_Jump]
; ============================================================================

sub_FFF345EB:
  ; XREF IN: 0xFFF38ADC(Code_Near_Jump), 0xFFF7FC48(Data_Offset)
  FFF345EB  FB42618D0000      mov.l   #byte_8D61, r4  ; XREF OUT: 0x00008D61:byte_8D61
  FFF345F1  5841              movu.b  [r4], r1
  FFF345F3  6101              cmp     #0, r1
  FFF345F5  201A              beq.b   loc_FFF3460F  ; XREF OUT: 0xFFF3460F:loc_FFF3460F
  FFF345F7  6603              mov.l   #0, r3
  FFF345F9  61A1              cmp     #0Ah, r1
  FFF345FB  210E              bne.b   loc_FFF34609  ; XREF OUT: 0xFFF34609:loc_FFF34609
  FFF345FD  FB22A50AF5FF      mov.l   #sub_FFF50AA5, r2  ; XREF OUT: 0xFFF50AA5:sub_FFF50AA5
  FFF34603  6604              mov.l   #0, r4
  FFF34605  0468C9FD          bra.a   sub_FFF10F6D  ; XREF OUT: 0xFFF10F6D:sub_FFF10F6D
loc_FFF34609:
  ; XREF IN: 0xFFF345FB(Code_Near_Jump)
  FFF34609  6612              mov.l   #1, r2
  FFF3460B  04A3C9FD          bra.a   sub_FFF10FAE  ; XREF OUT: 0xFFF10FAE:sub_FFF10FAE
loc_FFF3460F:
  ; XREF IN: 0xFFF345F5(Code_Near_Jump)
  FFF3460F  F8445E            mov.b   #5Eh, [r4] ; '^'
  FFF34612  02                rts
