; ============================================================================
; Function: sub_FFF22D3E
; Address:  0xFFF22D3E - 0xFFF22D69 (size=43 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF6B3C0 (sub_FFF6B3C0) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF22D3E:
  ; XREF IN: 0xFFF7F5D4(Data_Offset)
  FFF22D3E  7EA6              push.l  r6
  FFF22D40  66E1              mov.l   #0Eh, r1
  FFF22D42  057E8604          bsr.a   sub_FFF6B3C0  ; XREF OUT: 0xFFF6B3C0:sub_FFF6B3C0
  FFF22D46  6101              cmp     #0, r1
  FFF22D48  12                beq.s   loc_FFF22D52  ; XREF OUT: 0xFFF22D52:loc_FFF22D52
  FFF22D49  FB22732DF2FF      mov.l   #sub_FFF22D73, r2  ; XREF OUT: 0xFFF22D73:sub_FFF22D73
  FFF22D4F  6626              mov.l   #2, r6
  FFF22D51  09                bra.s   loc_FFF22D5A  ; XREF OUT: 0xFFF22D5A:loc_FFF22D5A
loc_FFF22D52:
  ; XREF IN: 0xFFF22D48(Code_Near_Jump)
  FFF22D52  FB22692DF2FF      mov.l   #sub_FFF22D69, r2  ; XREF OUT: 0xFFF22D69:sub_FFF22D69
  FFF22D58  6616              mov.l   #1, r6
loc_FFF22D5A:
  ; XREF IN: 0xFFF22D51(Code_Near_Jump)
  FFF22D5A  6604              mov.l   #0, r4
  FFF22D5C  754325            mov.l   #25h, r3 ; '%'
  FFF22D5F  EF21              mov.l   r2, r1
  FFF22D61  39EFBE            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF22D64  EF61              mov.l   r6, r1
  FFF22D66  3F6601            rtsd    #4, r6-r6
