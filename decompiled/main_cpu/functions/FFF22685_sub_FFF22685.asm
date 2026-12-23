; ============================================================================
; Function: sub_FFF22685
; Address:  0xFFF22685 - 0xFFF226B1 (size=44 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF10781 (sub_FFF10760) [Code_Near_Call]
; Callees (4):
;   -> 0xFFF22661 (sub_FFF22661) [Code_Near_Call]
;   -> 0xFFF05BD0 (sub_FFF05BD0) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
;   -> 0xFFF226EA (sub_FFF226EA) [Code_Near_Call]
; ============================================================================

sub_FFF22685:
  ; XREF IN: 0xFFF10781(Code_Near_Call), 0xFFF7F38C(Data_Offset)
  FFF22685  39DCFF            bsr.w   sub_FFF22661  ; XREF OUT: 0xFFF22661:sub_FFF22661
  FFF22688  6621              mov.l   #2, r1
  FFF2268A  054635FE          bsr.a   sub_FFF05BD0  ; XREF OUT: 0xFFF05BD0:sub_FFF05BD0
  FFF2268E  FB4208AB0000      mov.l   #byte_AB08, r4  ; XREF OUT: 0x0000AB08:byte_AB08
  FFF22694  5845              movu.b  [r4], r5
  FFF22696  755530            cmp     #30h, r5 ; '0'
  FFF22699  2112              bne.b   loc_FFF226AB  ; XREF OUT: 0xFFF226AB:loc_FFF226AB
  FFF2269B  6602              mov.l   #0, r2
  FFF2269D  FB12B126F2FF      mov.l   #sub_FFF226B1, r1  ; XREF OUT: 0xFFF226B1:sub_FFF226B1
  FFF226A3  6624              mov.l   #2, r4
  FFF226A5  EF23              mov.l   r2, r3
  FFF226A7  39A9C5            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF226AA  0C                bra.s   loc_FFF226AE  ; XREF OUT: 0xFFF226AE:loc_FFF226AE
loc_FFF226AB:
  ; XREF IN: 0xFFF22699(Code_Near_Jump)
  FFF226AB  393F00            bsr.w   sub_FFF226EA  ; XREF OUT: 0xFFF226EA:sub_FFF226EA
loc_FFF226AE:
  ; XREF IN: 0xFFF226AA(Code_Near_Jump)
  FFF226AE  6601              mov.l   #0, r1
  FFF226B0  02                rts
