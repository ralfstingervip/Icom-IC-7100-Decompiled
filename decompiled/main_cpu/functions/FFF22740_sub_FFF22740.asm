; ============================================================================
; Function: sub_FFF22740
; Address:  0xFFF22740 - 0xFFF22762 (size=34 bytes, chunks=1)
; Callees (2):
;   -> 0xFFF22B88 (sub_FFF22B88) [Code_Near_Call]
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF22740:
  ; XREF IN: 0xFFF7F8DC(Data_Offset)
  FFF22740  394804            bsr.w   sub_FFF22B88  ; XREF OUT: 0xFFF22B88:sub_FFF22B88
  FFF22743  FB4208AB0000      mov.l   #byte_AB08, r4  ; XREF OUT: 0x0000AB08:byte_AB08
  FFF22749  5845              movu.b  [r4], r5
  FFF2274B  755530            cmp     #30h, r5 ; '0'
  FFF2274E  2111              bne.b   loc_FFF2275F  ; XREF OUT: 0xFFF2275F:loc_FFF2275F
  FFF22750  6602              mov.l   #0, r2
  FFF22752  FB120BEDF1FF      mov.l   #sub_FFF1ED0B, r1  ; XREF OUT: 0xFFF1ED0B:sub_FFF1ED0B
  FFF22758  6614              mov.l   #1, r4
  FFF2275A  EF23              mov.l   r2, r3
  FFF2275C  39F4C4            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
loc_FFF2275F:
  ; XREF IN: 0xFFF2274E(Code_Near_Jump)
  FFF2275F  6611              mov.l   #1, r1
  FFF22761  02                rts
