; ============================================================================
; Function: sub_FFF22D03
; Address:  0xFFF22D03 - 0xFFF22D2E (size=43 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF6B3C0 (sub_FFF6B3C0) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF22D03:
  ; XREF IN: 0xFFF7F5CC(Data_Offset)
  FFF22D03  7EA6              push.l  r6
  FFF22D05  66E1              mov.l   #0Eh, r1
  FFF22D07  05B98604          bsr.a   sub_FFF6B3C0  ; XREF OUT: 0xFFF6B3C0:sub_FFF6B3C0
  FFF22D0B  6101              cmp     #0, r1
  FFF22D0D  12                beq.s   loc_FFF22D17  ; XREF OUT: 0xFFF22D17:loc_FFF22D17
  FFF22D0E  FB22372DF2FF      mov.l   #sub_FFF22D37, r2  ; XREF OUT: 0xFFF22D37:sub_FFF22D37
  FFF22D14  6626              mov.l   #2, r6
  FFF22D16  09                bra.s   loc_FFF22D1F  ; XREF OUT: 0xFFF22D1F:loc_FFF22D1F
loc_FFF22D17:
  ; XREF IN: 0xFFF22D0D(Code_Near_Jump)
  FFF22D17  FB222E2DF2FF      mov.l   #sub_FFF22D2E, r2  ; XREF OUT: 0xFFF22D2E:sub_FFF22D2E
  FFF22D1D  6616              mov.l   #1, r6
loc_FFF22D1F:
  ; XREF IN: 0xFFF22D16(Code_Near_Jump)
  FFF22D1F  6604              mov.l   #0, r4
  FFF22D21  754325            mov.l   #25h, r3 ; '%'
  FFF22D24  EF21              mov.l   r2, r1
  FFF22D26  392ABF            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF22D29  EF61              mov.l   r6, r1
  FFF22D2B  3F6601            rtsd    #4, r6-r6
