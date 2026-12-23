; ============================================================================
; Function: sub_FFF6B337
; Address:  0xFFF6B337 - 0xFFF6B365 (size=46 bytes, chunks=1)
; Callers (4):
;   <- 0xFFF6AA29 (sub_FFF6AA19) [Code_Near_Call]
;   <- 0xFFF6AA5A (sub_FFF6AA4A) [Code_Near_Call]
;   <- 0xFFF6ACEC (sub_FFF6ACDE) [Code_Near_Call]
;   <- 0xFFF6AD2D (sub_FFF6AD1F) [Code_Near_Call]
; ============================================================================

sub_FFF6B337:
  ; XREF IN: 0xFFF6AA29(Code_Near_Call), 0xFFF6AA5A(Code_Near_Call), 0xFFF6ACEC(Code_Near_Call), 0xFFF6AD2D(Code_Near_Call)
  FFF6B337  FB42D41A0100      mov.l   #byte_11AD4, r4  ; XREF OUT: 0x00011AD4:byte_11AD4
  FFF6B33D  5845              movu.b  [r4], r5
  FFF6B33F  6601              mov.l   #0, r1
  FFF6B341  6115              cmp     #1, r5
  FFF6B343  201F              beq.b   loc_FFF6B362  ; XREF OUT: 0xFFF6B362:loc_FFF6B362
  FFF6B345  FB42E3C30000      mov.l   #byte_C3E3, r4  ; XREF OUT: 0x0000C3E3:byte_C3E3
  FFF6B34B  5845              movu.b  [r4], r5
  FFF6B34D  6115              cmp     #1, r5
  FFF6B34F  2013              beq.b   loc_FFF6B362  ; XREF OUT: 0xFFF6B362:loc_FFF6B362
  FFF6B351  B2C5              movu.b  0Ah[r4], r5
  FFF6B353  6115              cmp     #1, r5
  FFF6B355  200D              beq.b   loc_FFF6B362  ; XREF OUT: 0xFFF6B362:loc_FFF6B362
  FFF6B357  B2CD              movu.b  0Bh[r4], r5
  FFF6B359  6115              cmp     #1, r5
  FFF6B35B  17                beq.s   loc_FFF6B362  ; XREF OUT: 0xFFF6B362:loc_FFF6B362
  FFF6B35C  59454D            movu.b  4Dh[r4], r5
  FFF6B35F  6115              cmp     #1, r5
  FFF6B361  1B                bne.s   loc_FFF6B364  ; XREF OUT: 0xFFF6B364:loc_FFF6B364
loc_FFF6B362:
  ; XREF IN: 0xFFF6B343(Code_Near_Jump), 0xFFF6B34F(Code_Near_Jump), 0xFFF6B355(Code_Near_Jump), 0xFFF6B35B(Code_Near_Jump)
  FFF6B362  6611              mov.l   #1, r1
loc_FFF6B364:
  ; XREF IN: 0xFFF6B361(Code_Near_Jump)
  FFF6B364  02                rts
