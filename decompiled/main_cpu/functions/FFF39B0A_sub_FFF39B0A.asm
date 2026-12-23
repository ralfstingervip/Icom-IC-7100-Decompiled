; ============================================================================
; Function: sub_FFF39B0A
; Address:  0xFFF39B0A - 0xFFF39B2E (size=36 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF35A74 (sub_FFF359DB) [Code_Near_Call]
;   <- 0xFFF39B09 (sub_FFF39B07) [Code_Near_Jump]
; ============================================================================

sub_FFF39B0A:
  ; XREF IN: 0xFFF35A74(Code_Near_Call)
  FFF39B0A  6611              mov.l   #1, r1
loc_FFF39B0C:
  ; XREF IN: 0xFFF39B09(Code_Near_Jump)
  FFF39B0C  FB529C360000      mov.l   #byte_369C, r5  ; XREF OUT: 0x0000369C:byte_369C
  FFF39B12  5B11              movu.b  r1, r1
  FFF39B14  FED154            movu.w  [r1, r5], r4
  FFF39B17  7545FF            mov.l   #-1, r5
  FFF39B1A  7604581B          cmp     #1B58h, r4
  FFF39B1E  280D              bge.b   loc_FFF39B2B  ; XREF OUT: 0xFFF39B2B:loc_FFF39B2B
  FFF39B20  EF45              mov.l   r4, r5
  FFF39B22  7615FF00          mul     #0FFh, r5
  FFF39B26  FD7895581B        divu    #1B58h, r5
loc_FFF39B2B:
  ; XREF IN: 0xFFF39B1E(Code_Near_Jump)
  FFF39B2B  5B51              movu.b  r5, r1
  FFF39B2D  02                rts
