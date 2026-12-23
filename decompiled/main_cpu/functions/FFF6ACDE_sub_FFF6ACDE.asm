; ============================================================================
; Function: sub_FFF6ACDE
; Address:  0xFFF6ACDE - 0xFFF6AD1F (size=65 bytes, chunks=1)
; Callees (8):
;   -> 0xFFF6B365 (sub_FFF6B365) [Code_Near_Call]
;   -> 0xFFF6B3C0 (sub_FFF6B3C0) [Code_Near_Call]
;   -> 0xFFF6B3F3 (sub_FFF6B3F3) [Code_Near_Jump]
;   -> 0xFFF6B337 (sub_FFF6B337) [Code_Near_Call]
;   -> 0xFFF10FAE (sub_FFF10FAE) [Code_Near_Jump]
;   -> 0xFFF6872F (sub_FFF6872F) [Code_Near_Call]
;   -> 0xFFF445DE (sub_FFF445DE) [Code_Near_Call]
;   -> 0xFFF10F6D (sub_FFF10F6D) [Code_Near_Jump]
; ============================================================================

sub_FFF6ACDE:
  ; XREF IN: 0xFFF7FB10(Data_Offset)
  FFF6ACDE  6631              mov.l   #3, r1
  FFF6ACE0  398506            bsr.w   sub_FFF6B365  ; XREF OUT: 0xFFF6B365:sub_FFF6B365
  FFF6ACE3  39DD06            bsr.w   sub_FFF6B3C0  ; XREF OUT: 0xFFF6B3C0:sub_FFF6B3C0
  FFF6ACE6  6101              cmp     #0, r1
  FFF6ACE8  14                beq.s   loc_FFF6ACEC  ; XREF OUT: 0xFFF6ACEC:loc_FFF6ACEC
  FFF6ACE9  380A07            bra.w   sub_FFF6B3F3  ; XREF OUT: 0xFFF6B3F3:sub_FFF6B3F3
loc_FFF6ACEC:
  ; XREF IN: 0xFFF6ACE8(Code_Near_Jump)
  FFF6ACEC  394B06            bsr.w   sub_FFF6B337  ; XREF OUT: 0xFFF6B337:sub_FFF6B337
  FFF6ACEF  6101              cmp     #0, r1
  FFF6ACF1  200D              beq.b   loc_FFF6ACFE  ; XREF OUT: 0xFFF6ACFE:loc_FFF6ACFE
  FFF6ACF3  6603              mov.l   #0, r3
  FFF6ACF5  6612              mov.l   #1, r2
  FFF6ACF7  75415A            mov.l   #5Ah, r1 ; 'Z'
  FFF6ACFA  04B462FA          bra.a   sub_FFF10FAE  ; XREF OUT: 0xFFF10FAE:sub_FFF10FAE
loc_FFF6ACFE:
  ; XREF IN: 0xFFF6ACF1(Code_Near_Jump)
  FFF6ACFE  0531DAFF          bsr.a   sub_FFF6872F  ; XREF OUT: 0xFFF6872F:sub_FFF6872F
  FFF6AD02  6101              cmp     #0, r1
  FFF6AD04  11                beq.s   loc_FFF6AD0D  ; XREF OUT: 0xFFF6AD0D:loc_FFF6AD0D
  FFF6AD05  05D998FD          bsr.a   sub_FFF445DE  ; XREF OUT: 0xFFF445DE:sub_FFF445DE
  FFF6AD09  6101              cmp     #0, r1
  FFF6AD0B  2113              bne.b   loc_FFF6AD1E  ; XREF OUT: 0xFFF6AD1E:loc_FFF6AD1E
loc_FFF6AD0D:
  ; XREF IN: 0xFFF6AD04(Code_Near_Jump)
  FFF6AD0D  6603              mov.l   #0, r3
  FFF6AD0F  FB2229A9F6FF      mov.l   #sub_FFF6A929, r2  ; XREF OUT: 0xFFF6A929:sub_FFF6A929
  FFF6AD15  EF34              mov.l   r3, r4
  FFF6AD17  75412B            mov.l   #2Bh, r1 ; '+'
  FFF6AD1A  045362FA          bra.a   sub_FFF10F6D  ; XREF OUT: 0xFFF10F6D:sub_FFF10F6D
loc_FFF6AD1E:
  ; XREF IN: 0xFFF6AD0B(Code_Near_Jump)
  FFF6AD1E  02                rts
