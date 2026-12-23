; ============================================================================
; Function: sub_FFF6581B
; Address:  0xFFF6581B - 0xFFF6583C (size=33 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF69C07 (sub_FFF699BB) [Code_Near_Call]
;   <- 0xFFF6A492 (sub_FFF6A2BA) [Code_Near_Call]
; ============================================================================

sub_FFF6581B:
  ; XREF IN: 0xFFF69C07(Code_Near_Call), 0xFFF6A492(Code_Near_Call)
  FFF6581B  FB42291A0100      mov.l   #byte_11A29, r4  ; XREF OUT: 0x00011A29:byte_11A29
  FFF65821  5845              movu.b  [r4], r5
  FFF65823  6105              cmp     #0, r5
  FFF65825  15                beq.s   loc_FFF6582A  ; XREF OUT: 0xFFF6582A:loc_FFF6582A
  FFF65826  6615              mov.l   #1, r5
  FFF65828  2E11              bra.b   loc_FFF65839  ; XREF OUT: 0xFFF65839:loc_FFF65839
loc_FFF6582A:
  ; XREF IN: 0xFFF65825(Code_Near_Jump)
  FFF6582A  FB422B1A0100      mov.l   #byte_11A2B, r4  ; XREF OUT: 0x00011A2B:byte_11A2B
  FFF65830  5845              movu.b  [r4], r5
  FFF65832  6115              cmp     #1, r5
  FFF65834  FCDB50            sceq.l  r5
  FFF65837  7E15              neg     r5
loc_FFF65839:
  ; XREF IN: 0xFFF65828(Code_Near_Jump)
  FFF65839  CF51              mov.b   r5, r1
  FFF6583B  02                rts
