; ============================================================================
; Function: sub_FFF767FF
; Address:  0xFFF767FF - 0xFFF76815 (size=22 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF769C5 (sub_FFF76841) [Code_Near_Call]
; ============================================================================

sub_FFF767FF:
  ; XREF IN: 0xFFF769C5(Code_Near_Call)
  FFF767FF  EF14              mov.l   r1, r4
  FFF76801  FB12B07EF8FF      mov.l   #unk_FFF87EB0, r1  ; XREF OUT: 0xFFF87EB0:unk_FFF87EB0
  FFF76807  0F                bra.s   loc_FFF7680E  ; XREF OUT: 0xFFF7680E:loc_FFF7680E
loc_FFF76808:
  ; XREF IN: 0xFFF76812(Code_Near_Jump)
  FFF76808  4745              cmp     r4, r5
  FFF7680A  220A              bgeu.b  loc_FFF76814  ; XREF OUT: 0xFFF76814:loc_FFF76814
  FFF7680C  6281              add     #8, r1
loc_FFF7680E:
  ; XREF IN: 0xFFF76807(Code_Near_Jump)
  FFF7680E  EC15              mov.l   [r1], r5
  FFF76810  6105              cmp     #0, r5
  FFF76812  21F6              bne.b   loc_FFF76808  ; XREF OUT: 0xFFF76808:loc_FFF76808
loc_FFF76814:
  ; XREF IN: 0xFFF7680A(Code_Near_Jump)
  FFF76814  02                rts
