; ============================================================================
; Function: sub_FFF0A920
; Address:  0xFFF0A920 - 0xFFF0A937 (size=23 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF0A94D (sub_FFF0A93A) [Code_Near_Call]
;   <- 0xFFF0B718 (sub_FFF0B714) [Code_Near_Call]
; ============================================================================

sub_FFF0A920:
  ; XREF IN: 0xFFF0A94D(Code_Near_Call), 0xFFF0B718(Code_Near_Call)
  FFF0A920  FB42F0060000      mov.l   #byte_6F0, r4  ; XREF OUT: 0x000006F0:byte_6F0
  FFF0A926  6601              mov.l   #0, r1
  FFF0A928  0D                bra.s   loc_FFF0A92D  ; XREF OUT: 0xFFF0A92D:loc_FFF0A92D
loc_FFF0A929:
  ; XREF IN: 0xFFF0A932(Code_Near_Jump)
  FFF0A929  6211              add     #1, r1
  FFF0A92B  6284              add     #8, r4
loc_FFF0A92D:
  ; XREF IN: 0xFFF0A928(Code_Near_Jump)
  FFF0A92D  5845              movu.b  [r4], r5
  FFF0A92F  7555FF            cmp     #-1, r5
  FFF0A932  21F7              bne.b   loc_FFF0A929  ; XREF OUT: 0xFFF0A929:loc_FFF0A929
  FFF0A934  5B11              movu.b  r1, r1
  FFF0A936  02                rts
