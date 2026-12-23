; ============================================================================
; Function: sub_FFF3453E
; Address:  0xFFF3453E - 0xFFF34566 (size=40 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF38917 (sub_FFF38917) [Code_Near_Jump]
; Callees (2):
;   -> 0xFFF10F6D (sub_FFF10F6D) [Code_Near_Jump]
;   -> 0xFFF10FAE (sub_FFF10FAE) [Code_Near_Jump]
; ============================================================================

sub_FFF3453E:
  ; XREF IN: 0xFFF38917(Code_Near_Jump), 0xFFF7FC24(Data_Offset)
  FFF3453E  FB42618D0000      mov.l   #byte_8D61, r4  ; XREF OUT: 0x00008D61:byte_8D61
  FFF34544  5841              movu.b  [r4], r1
  FFF34546  6101              cmp     #0, r1
  FFF34548  201A              beq.b   loc_FFF34562  ; XREF OUT: 0xFFF34562:loc_FFF34562
  FFF3454A  6603              mov.l   #0, r3
  FFF3454C  6191              cmp     #9, r1
  FFF3454E  210E              bne.b   loc_FFF3455C  ; XREF OUT: 0xFFF3455C:loc_FFF3455C
  FFF34550  FB223A36F5FF      mov.l   #sub_FFF5363A, r2  ; XREF OUT: 0xFFF5363A:sub_FFF5363A
  FFF34556  6604              mov.l   #0, r4
  FFF34558  0415CAFD          bra.a   sub_FFF10F6D  ; XREF OUT: 0xFFF10F6D:sub_FFF10F6D
loc_FFF3455C:
  ; XREF IN: 0xFFF3454E(Code_Near_Jump)
  FFF3455C  6612              mov.l   #1, r2
  FFF3455E  0450CAFD          bra.a   sub_FFF10FAE  ; XREF OUT: 0xFFF10FAE:sub_FFF10FAE
loc_FFF34562:
  ; XREF IN: 0xFFF34548(Code_Near_Jump)
  FFF34562  F8445E            mov.b   #5Eh, [r4] ; '^'
  FFF34565  02                rts
