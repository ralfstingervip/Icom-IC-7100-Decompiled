; ============================================================================
; Function: sub_FFF0AD6C
; Address:  0xFFF0AD6C - 0xFFF0AD93 (size=39 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF3F3F3 (sub_FFF3F3F3) [Code_Near_Call]
;   -> 0xFFF0AAC6 (sub_FFF0AAC6) [Code_Near_Call]
; ============================================================================

sub_FFF0AD6C:
  ; XREF IN: 0xFFF7D608(Data_Offset)
  FFF0AD6C  7EA6              push.l  r6
  FFF0AD6E  FB52BED30000      mov.l   #byte_D3BE, r5  ; XREF OUT: 0x0000D3BE:byte_D3BE
  FFF0AD74  EF16              mov.l   r1, r6
  FFF0AD76  F457              btst    #7, [r5].b
  FFF0AD78  11                beq.s   loc_FFF0AD81  ; XREF OUT: 0xFFF0AD81:loc_FFF0AD81
  FFF0AD79  7545FF            mov.l   #-1, r5
  FFF0AD7C  FD2065            mov.b   r5, [r6+]
  FFF0AD7F  2E0F              bra.b   loc_FFF0AD8E  ; XREF OUT: 0xFFF0AD8E:loc_FFF0AD8E
loc_FFF0AD81:
  ; XREF IN: 0xFFF0AD78(Code_Near_Jump)
  FFF0AD81  05724603          bsr.a   sub_FFF3F3F3  ; XREF OUT: 0xFFF3F3F3:sub_FFF3F3F3
  FFF0AD85  EF12              mov.l   r1, r2
  FFF0AD87  EF61              mov.l   r6, r1
  FFF0AD89  393DFD            bsr.w   sub_FFF0AAC6  ; XREF OUT: 0xFFF0AAC6:sub_FFF0AAC6
  FFF0AD8C  EF16              mov.l   r1, r6
loc_FFF0AD8E:
  ; XREF IN: 0xFFF0AD7F(Code_Near_Jump)
  FFF0AD8E  EF61              mov.l   r6, r1
  FFF0AD90  3F6601            rtsd    #4, r6-r6
