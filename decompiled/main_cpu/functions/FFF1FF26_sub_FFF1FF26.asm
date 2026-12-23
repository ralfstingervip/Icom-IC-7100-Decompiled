; ============================================================================
; Function: sub_FFF1FF26
; Address:  0xFFF1FF26 - 0xFFF1FF44 (size=30 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1FF17 (sub_FFF1FF17) [Code_Near_Call]
; ============================================================================

sub_FFF1FF26:
  ; XREF IN: 0xFFF1FF17(Code_Near_Call)
  FFF1FF26  FB3211C10000      mov.l   #byte_C111, r3  ; XREF OUT: 0x0000C111:byte_C111
  FFF1FF2C  5834              movu.b  [r3], r4
  FFF1FF2E  7554FF            cmp     #-1, r4
  FFF1FF31  2810              bge.b   loc_FFF1FF41  ; XREF OUT: 0xFFF1FF41:loc_FFF1FF41
  FFF1FF33  FB52ABD50000      mov.l   #byte_D5AB, r5  ; XREF OUT: 0x0000D5AB:byte_D5AB
  FFF1FF39  F056              bset    #6, [r5].b
  FFF1FF3B  6214              add     #1, r4
  FFF1FF3D  F054              bset    #4, [r5].b
  FFF1FF3F  C334              mov.b   r4, [r3]
loc_FFF1FF41:
  ; XREF IN: 0xFFF1FF31(Code_Near_Jump)
  FFF1FF41  6601              mov.l   #0, r1
  FFF1FF43  02                rts
