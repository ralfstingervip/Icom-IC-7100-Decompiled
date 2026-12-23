; ============================================================================
; Function: sub_FFF23F5B
; Address:  0xFFF23F5B - 0xFFF23F96 (size=59 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
;   -> 0xFFF4DE08 (sub_FFF4DE08) [Code_Near_Call]
; ============================================================================

sub_FFF23F5B:
  ; XREF IN: 0xFFF7F984(Data_Offset)
  FFF23F5B  FB4240050000      mov.l   #byte_540, r4  ; XREF OUT: 0x00000540:byte_540
  FFF23F61  B0C5              movu.b  2[r4], r5
  FFF23F63  FB226269F1FF      mov.l   #sub_FFF16962, r2  ; XREF OUT: 0xFFF16962:sub_FFF16962
  FFF23F69  6105              cmp     #0, r5
  FFF23F6B  211A              bne.b   loc_FFF23F85  ; XREF OUT: 0xFFF23F85:loc_FFF23F85
  FFF23F6D  FB4250050000      mov.l   #byte_550, r4  ; XREF OUT: 0x00000550:byte_550
  FFF23F73  594596            movu.b  96h[r4], r5
  FFF23F76  FB224F3FF2FF      mov.l   #sub_FFF23F4F, r2  ; XREF OUT: 0xFFF23F4F:sub_FFF23F4F
  FFF23F7C  6105              cmp     #0, r5
  FFF23F7E  17                beq.s   loc_FFF23F85  ; XREF OUT: 0xFFF23F85:loc_FFF23F85
  FFF23F7F  FB22533FF2FF      mov.l   #sub_FFF23F53, r2  ; XREF OUT: 0xFFF23F53:sub_FFF23F53
loc_FFF23F85:
  ; XREF IN: 0xFFF23F6B(Code_Near_Jump), 0xFFF23F7E(Code_Near_Jump)
  FFF23F85  6604              mov.l   #0, r4
  FFF23F87  754325            mov.l   #25h, r3 ; '%'
  FFF23F8A  EF21              mov.l   r2, r1
  FFF23F8C  39C4AC            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF23F8F  05799E02          bsr.a   sub_FFF4DE08  ; XREF OUT: 0xFFF4DE08:sub_FFF4DE08
  FFF23F93  6601              mov.l   #0, r1
  FFF23F95  02                rts
