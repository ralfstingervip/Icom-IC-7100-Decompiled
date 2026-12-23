; ============================================================================
; Function: sub_FFF1EE74
; Address:  0xFFF1EE74 - 0xFFF1EE9A (size=38 bytes, chunks=1)
; Callees (1):
;   -> 0xFFF1EC50 (sub_FFF1EC50) [Code_Near_Call]
; ============================================================================

sub_FFF1EE74:
  ; XREF IN: 0xFFF7F234(Data_Offset)
  FFF1EE74  FB4208AB0000      mov.l   #byte_AB08, r4  ; XREF OUT: 0x0000AB08:byte_AB08
  FFF1EE7A  5845              movu.b  [r4], r5
  FFF1EE7C  FB129AEEF1FF      mov.l   #sub_FFF1EE9A, r1  ; XREF OUT: 0xFFF1EE9A:sub_FFF1EE9A
  FFF1EE82  FB22B5EEF1FF      mov.l   #sub_FFF1EEB5, r2  ; XREF OUT: 0xFFF1EEB5:sub_FFF1EEB5
  FFF1EE88  6604              mov.l   #0, r4
  FFF1EE8A  7543C8            mov.l   #-38h, r3
  FFF1EE8D  755530            cmp     #30h, r5 ; '0'
  FFF1EE90  14                beq.s   loc_FFF1EE94  ; XREF OUT: 0xFFF1EE94:loc_FFF1EE94
  FFF1EE91  75437D            mov.l   #7Dh, r3 ; '}'
loc_FFF1EE94:
  ; XREF IN: 0xFFF1EE90(Code_Near_Jump)
  FFF1EE94  39BCFD            bsr.w   sub_FFF1EC50  ; XREF OUT: 0xFFF1EC50:sub_FFF1EC50
  FFF1EE97  6611              mov.l   #1, r1
  FFF1EE99  02                rts
