; ============================================================================
; Function: sub_FFF5BB17
; Address:  0xFFF5BB17 - 0xFFF5BB46 (size=47 bytes, chunks=1)
; ============================================================================

sub_FFF5BB17:
  FFF5BB17  5B11              movu.b  r1, r1
  FFF5BB19  FB421EFF0000      mov.l   #byte_FF1E, r4  ; XREF OUT: 0x0000FF1E:byte_FF1E
  FFF5BB1F  75431B            mov.l   #1Bh, r3
  FFF5BB22  45410D            cmp     0Dh[r4], r1
  FFF5BB25  281E              bge.b   loc_FFF5BB43  ; XREF OUT: 0xFFF5BB43:loc_FFF5BB43
  FFF5BB27  FB425FD10000      mov.l   #byte_D15F, r4  ; XREF OUT: 0x0000D15F:byte_D15F
loc_FFF5BB2D:
  ; XREF IN: 0xFFF5BB41(Code_Near_Jump)
  FFF5BB2D  FEC345            movu.b  [r3, r4], r5
  FFF5BB30  7555FF            cmp     #-1, r5
  FFF5BB33  10                beq.s   loc_FFF5BB3B  ; XREF OUT: 0xFFF5BB3B:loc_FFF5BB3B
  FFF5BB34  4715              cmp     r1, r5
  FFF5BB36  2A05              bgt.b   loc_FFF5BB3B  ; XREF OUT: 0xFFF5BB3B:loc_FFF5BB3B
  FFF5BB38  6013              sub     #1, r3
  FFF5BB3A  09                bra.s   loc_FFF5BB43  ; XREF OUT: 0xFFF5BB43:loc_FFF5BB43
loc_FFF5BB3B:
  ; XREF IN: 0xFFF5BB33(Code_Near_Jump), 0xFFF5BB36(Code_Near_Jump)
  FFF5BB3B  6013              sub     #1, r3
  FFF5BB3D  5B33              movu.b  r3, r3
  FFF5BB3F  6103              cmp     #0, r3
  FFF5BB41  2AEC              bgt.b   loc_FFF5BB2D  ; XREF OUT: 0xFFF5BB2D:loc_FFF5BB2D
loc_FFF5BB43:
  ; XREF IN: 0xFFF5BB25(Code_Near_Jump), 0xFFF5BB3A(Code_Near_Jump)
  FFF5BB43  5B31              movu.b  r3, r1
  FFF5BB45  02                rts
