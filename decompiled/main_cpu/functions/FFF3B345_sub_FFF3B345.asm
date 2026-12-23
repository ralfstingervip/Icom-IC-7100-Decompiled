; ============================================================================
; Function: sub_FFF3B345
; Address:  0xFFF3B345 - 0xFFF3B383 (size=62 bytes, chunks=1)
; Callees (5):
;   -> 0xFFF55953 (sub_FFF55953) [Code_Near_Call]
;   -> 0xFFF2B87B (sub_FFF2B87B) [Code_Near_Call]
;   -> 0xFFF5BBBF (sub_FFF5BBBF) [Code_Near_Call]
;   -> 0xFFF2B8AD (sub_FFF2B8AD) [Code_Near_Call]
;   -> 0xFFF0F3E5 (sub_FFF0F3E5) [Code_Near_Jump]
; ============================================================================

sub_FFF3B345:
  ; XREF IN: 0xFFF86A90(Data_Offset)
  FFF3B345  FB4222D90000      mov.l   #byte_D922, r4  ; XREF OUT: 0x0000D922:byte_D922
  FFF3B34B  5845              movu.b  [r4], r5
  FFF3B34D  6105              cmp     #0, r5
  FFF3B34F  2114              bne.b   loc_FFF3B363  ; XREF OUT: 0xFFF3B363:loc_FFF3B363
  FFF3B351  0502A601          bsr.a   sub_FFF55953  ; XREF OUT: 0xFFF55953:sub_FFF55953
  FFF3B355  6151              cmp     #5, r1
  FFF3B357  1C                bne.s   loc_FFF3B35B  ; XREF OUT: 0xFFF3B35B:loc_FFF3B35B
  FFF3B358  6631              mov.l   #3, r1
  FFF3B35A  0B                bra.s   loc_FFF3B35D  ; XREF OUT: 0xFFF3B35D:loc_FFF3B35D
loc_FFF3B35B:
  ; XREF IN: 0xFFF3B357(Code_Near_Jump)
  FFF3B35B  6601              mov.l   #0, r1
loc_FFF3B35D:
  ; XREF IN: 0xFFF3B35A(Code_Near_Jump)
  FFF3B35D  051E05FF          bsr.a   sub_FFF2B87B  ; XREF OUT: 0xFFF2B87B:sub_FFF2B87B
  FFF3B361  2E18              bra.b   loc_FFF3B379  ; XREF OUT: 0xFFF3B379:loc_FFF3B379
loc_FFF3B363:
  ; XREF IN: 0xFFF3B34F(Code_Near_Jump)
  FFF3B363  FB52EBF10000      mov.l   #byte_F1EB, r5  ; XREF OUT: 0x0000F1EB:byte_F1EB
  FFF3B369  B7D2              movu.b  1Eh[r5], r2
  FFF3B36B  6102              cmp     #0, r2
  FFF3B36D  200C              beq.b   loc_FFF3B379  ; XREF OUT: 0xFFF3B379:loc_FFF3B379
  FFF3B36F  FB120AF20000      mov.l   #byte_F20A, r1  ; XREF OUT: 0x0000F20A:byte_F20A
  FFF3B375  054A0802          bsr.a   sub_FFF5BBBF  ; XREF OUT: 0xFFF5BBBF:sub_FFF5BBBF
loc_FFF3B379:
  ; XREF IN: 0xFFF3B361(Code_Near_Jump), 0xFFF3B36D(Code_Near_Jump)
  FFF3B379  6601              mov.l   #0, r1
  FFF3B37B  053205FF          bsr.a   sub_FFF2B8AD  ; XREF OUT: 0xFFF2B8AD:sub_FFF2B8AD
  FFF3B37F  046640FD          bra.a   sub_FFF0F3E5  ; XREF OUT: 0xFFF0F3E5:sub_FFF0F3E5
