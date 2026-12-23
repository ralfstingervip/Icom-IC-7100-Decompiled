; ============================================================================
; Function: sub_FFF38850
; Address:  0xFFF38850 - 0xFFF3886E (size=30 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF53B7C (sub_FFF53B7C) [Code_Near_Call]
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF38850:
  ; XREF IN: 0xFFF809DC(Data_Offset)
  FFF38850  7EA6              push.l  r6
  FFF38852  EF16              mov.l   r1, r6
  FFF38854  6601              mov.l   #0, r1
  FFF38856  0526B301          bsr.a   sub_FFF53B7C  ; XREF OUT: 0xFFF53B7C:sub_FFF53B7C
  FFF3885A  6101              cmp     #0, r1
  FFF3885C  1C                bne.s   loc_FFF38860  ; XREF OUT: 0xFFF38860:loc_FFF38860
  FFF3885D  F86401            mov.b   #1, [r6]
loc_FFF38860:
  ; XREF IN: 0xFFF3885C(Code_Near_Jump)
  FFF38860  FB123B88F3FF      mov.l   #sub_FFF3883B, r1  ; XREF OUT: 0xFFF3883B:sub_FFF3883B
  FFF38866  39F6EC            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF38869  6611              mov.l   #1, r1
  FFF3886B  3F6601            rtsd    #4, r6-r6
