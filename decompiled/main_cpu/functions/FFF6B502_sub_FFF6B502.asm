; ============================================================================
; Function: sub_FFF6B502
; Address:  0xFFF6B502 - 0xFFF6B52F (size=45 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF38F3B (sub_FFF38F37) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF6B42E (sub_FFF6B42E) [Code_Near_Call]
; ============================================================================

sub_FFF6B502:
  ; XREF IN: 0xFFF38F3B(Code_Near_Call)
  FFF6B502  6E67              pushm   r6-r7
  FFF6B504  FB42581C0100      mov.l   #byte_11C58, r4  ; XREF OUT: 0x00011C58:byte_11C58
  FFF6B50A  5845              movu.b  [r4], r5
  FFF6B50C  6105              cmp     #0, r5
  FFF6B50E  211E              bne.b   loc_FFF6B52C  ; XREF OUT: 0xFFF6B52C:loc_FFF6B52C
  FFF6B510  FB5284220000      mov.l   #byte_2284, r5  ; XREF OUT: 0x00002284:byte_2284
  FFF6B516  5C56              movu.w  [r5], r6
  FFF6B518  B85F              movu.w  2[r5], r7
  FFF6B51A  F84437            mov.b   #37h, [r4] ; '7'
  FFF6B51D  6601              mov.l   #0, r1
  FFF6B51F  390FFF            bsr.w   sub_FFF6B42E  ; XREF OUT: 0xFFF6B42E:sub_FFF6B42E
  FFF6B522  FB5284220000      mov.l   #byte_2284, r5  ; XREF OUT: 0x00002284:byte_2284
  FFF6B528  D356              mov.w   r6, [r5]
  FFF6B52A  905F              mov.w   r7, 2[r5]
loc_FFF6B52C:
  ; XREF IN: 0xFFF6B50E(Code_Near_Jump)
  FFF6B52C  3F6702            rtsd    #8, r6-r7
