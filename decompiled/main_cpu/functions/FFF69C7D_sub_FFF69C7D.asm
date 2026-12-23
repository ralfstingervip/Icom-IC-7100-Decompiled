; ============================================================================
; Function: sub_FFF69C7D
; Address:  0xFFF69C7D - 0xFFF69CA2 (size=37 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF38F6A (sub_FFF38F57) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF6BCC2 (sub_FFF6BCC2) [Code_Near_Call]
; ============================================================================

sub_FFF69C7D:
  ; XREF IN: 0xFFF38F6A(Code_Near_Call)
  FFF69C7D  FB42581C0100      mov.l   #byte_11C58, r4  ; XREF OUT: 0x00011C58:byte_11C58
  FFF69C83  5845              movu.b  [r4], r5
  FFF69C85  6611              mov.l   #1, r1
  FFF69C87  6105              cmp     #0, r5
  FFF69C89  2118              bne.b   loc_FFF69CA1  ; XREF OUT: 0xFFF69CA1:loc_FFF69CA1
  FFF69C8B  393720            bsr.w   sub_FFF6BCC2  ; XREF OUT: 0xFFF6BCC2:sub_FFF6BCC2
  FFF69C8E  FB52D81A0100      mov.l   #byte_11AD8, r5  ; XREF OUT: 0x00011AD8:byte_11AD8
  FFF69C94  FB42581C0100      mov.l   #byte_11C58, r4  ; XREF OUT: 0x00011C58:byte_11C58
  FFF69C9A  F05F              bclr    #7, [r5].b
  FFF69C9C  F8443A            mov.b   #3Ah, [r4] ; ':'
  FFF69C9F  6601              mov.l   #0, r1
loc_FFF69CA1:
  ; XREF IN: 0xFFF69C89(Code_Near_Jump)
  FFF69CA1  02                rts
