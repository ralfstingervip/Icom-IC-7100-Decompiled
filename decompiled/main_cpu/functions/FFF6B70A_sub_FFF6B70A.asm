; ============================================================================
; Function: sub_FFF6B70A
; Address:  0xFFF6B70A - 0xFFF6B739 (size=47 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF38F80 (sub_FFF38F57) [Code_Near_Call]
;   <- 0xFFF69D11 (sub_FFF69CA2) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF6B5B4 (sub_FFF6B5B4) [Code_Near_Call]
; ============================================================================

sub_FFF6B70A:
  ; XREF IN: 0xFFF38F80(Code_Near_Call), 0xFFF69D11(Code_Near_Call)
  FFF6B70A  6E67              pushm   r6-r7
  FFF6B70C  FB42581C0100      mov.l   #byte_11C58, r4  ; XREF OUT: 0x00011C58:byte_11C58
  FFF6B712  5845              movu.b  [r4], r5
  FFF6B714  6105              cmp     #0, r5
  FFF6B716  2120              bne.b   loc_FFF6B736  ; XREF OUT: 0xFFF6B736:loc_FFF6B736
  FFF6B718  FB5284220000      mov.l   #byte_2284, r5  ; XREF OUT: 0x00002284:byte_2284
  FFF6B71E  6601              mov.l   #0, r1
  FFF6B720  B8D6              movu.w  4[r5], r6
  FFF6B722  B8DF              movu.w  6[r5], r7
  FFF6B724  F84435            mov.b   #35h, [r4] ; '5'
  FFF6B727  EF12              mov.l   r1, r2
  FFF6B729  398BFE            bsr.w   sub_FFF6B5B4  ; XREF OUT: 0xFFF6B5B4:sub_FFF6B5B4
  FFF6B72C  FB5284220000      mov.l   #byte_2284, r5  ; XREF OUT: 0x00002284:byte_2284
  FFF6B732  90D6              mov.w   r6, 4[r5]
  FFF6B734  90DF              mov.w   r7, 6[r5]
loc_FFF6B736:
  ; XREF IN: 0xFFF6B716(Code_Near_Jump)
  FFF6B736  3F6702            rtsd    #8, r6-r7
