; ============================================================================
; Function: sub_FFF229E6
; Address:  0xFFF229E6 - 0xFFF22A0E (size=40 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF2280F (sub_FFF22762) [Code_Near_Call]
;   <- 0xFFF228CC (sub_FFF2283B) [Code_Near_Call]
;   <- 0xFFF22982 (sub_FFF228EB) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF22B88 (sub_FFF22B88) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
;   -> 0xFFF05BD0 (sub_FFF05BD0) [Code_Near_Call]
; ============================================================================

sub_FFF229E6:
  ; XREF IN: 0xFFF2280F(Code_Near_Call), 0xFFF228CC(Code_Near_Call), 0xFFF22982(Code_Near_Call), 0xFFF7F8FC(Data_Offset)
  FFF229E6  39A201            bsr.w   sub_FFF22B88  ; XREF OUT: 0xFFF22B88:sub_FFF22B88
  FFF229E9  FB4208AB0000      mov.l   #byte_AB08, r4  ; XREF OUT: 0x0000AB08:byte_AB08
  FFF229EF  5845              movu.b  [r4], r5
  FFF229F1  755530            cmp     #30h, r5 ; '0'
  FFF229F4  2111              bne.b   loc_FFF22A05  ; XREF OUT: 0xFFF22A05:loc_FFF22A05
  FFF229F6  6602              mov.l   #0, r2
  FFF229F8  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF229FE  6614              mov.l   #1, r4
  FFF22A00  EF23              mov.l   r2, r3
  FFF22A02  394EC2            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
loc_FFF22A05:
  ; XREF IN: 0xFFF229F4(Code_Near_Jump)
  FFF22A05  6621              mov.l   #2, r1
  FFF22A07  05C931FE          bsr.a   sub_FFF05BD0  ; XREF OUT: 0xFFF05BD0:sub_FFF05BD0
  FFF22A0B  6601              mov.l   #0, r1
  FFF22A0D  02                rts
