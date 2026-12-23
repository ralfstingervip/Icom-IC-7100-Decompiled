; ============================================================================
; Function: sub_FFF6B52F
; Address:  0xFFF6B52F - 0xFFF6B543 (size=20 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF38F2B (sub_FFF38F27) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF6B42E (sub_FFF6B42E) [Code_Near_Jump]
; ============================================================================

sub_FFF6B52F:
  ; XREF IN: 0xFFF38F2B(Code_Near_Call)
  FFF6B52F  FB42581C0100      mov.l   #byte_11C58, r4  ; XREF OUT: 0x00011C58:byte_11C58
  FFF6B535  5845              movu.b  [r4], r5
  FFF6B537  6105              cmp     #0, r5
  FFF6B539  19                bne.s   loc_FFF6B542  ; XREF OUT: 0xFFF6B542:loc_FFF6B542
  FFF6B53A  F84438            mov.b   #38h, [r4] ; '8'
  FFF6B53D  6601              mov.l   #0, r1
  FFF6B53F  38EFFE            bra.w   sub_FFF6B42E  ; XREF OUT: 0xFFF6B42E:sub_FFF6B42E
loc_FFF6B542:
  ; XREF IN: 0xFFF6B539(Code_Near_Jump)
  FFF6B542  02                rts
