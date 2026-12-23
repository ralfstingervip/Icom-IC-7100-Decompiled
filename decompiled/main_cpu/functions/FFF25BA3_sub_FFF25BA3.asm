; ============================================================================
; Function: sub_FFF25BA3
; Address:  0xFFF25BA3 - 0xFFF25BF3 (size=80 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF26622 (sub_FFF2652E) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF0E479 (sub_FFF0E479) [Code_Near_Call]
; ============================================================================

sub_FFF25BA3:
  ; XREF IN: 0xFFF26622(Code_Near_Call)
  FFF25BA3  7EA6              push.l  r6
  FFF25BA5  FB52EAD50000      mov.l   #byte_D5EA, r5  ; XREF OUT: 0x0000D5EA:byte_D5EA
  FFF25BAB  B251              movu.b  8[r5], r1
  FFF25BAD  6606              mov.l   #0, r6
  FFF25BAF  64F1              and     #0Fh, r1
  FFF25BB1  05C888FE          bsr.a   sub_FFF0E479  ; XREF OUT: 0xFFF0E479:sub_FFF0E479
  FFF25BB5  FB52FFD50000      mov.l   #byte_D5FF, r5  ; XREF OUT: 0x0000D5FF:byte_D5FF
  FFF25BBB  5854              movu.b  [r5], r4
  FFF25BBD  6331              mul     #3, r1
  FFF25BBF  4B41              add     r4, r1
  FFF25BC1  FB327EC10000      mov.l   #byte_C17E, r3  ; XREF OUT: 0x0000C17E:byte_C17E
  FFF25BC7  FEC135            movu.b  [r1, r3], r5
  FFF25BCA  6105              cmp     #0, r5
  FFF25BCC  14                beq.s   loc_FFF25BD0  ; XREF OUT: 0xFFF25BD0:loc_FFF25BD0
  FFF25BCD  714601            add     #1, r4, r6
loc_FFF25BD0:
  ; XREF IN: 0xFFF25BCC(Code_Near_Jump)
  FFF25BD0  FB42EDB6F9FF      mov.l   #unk_FFF9B6ED, r4  ; XREF OUT: 0xFFF9B6ED:unk_FFF9B6ED
  FFF25BD6  5B66              movu.b  r6, r6
  FFF25BD8  FEC645            movu.b  [r6, r4], r5
  FFF25BDB  FB32F0B10000      mov.l   #byte_B1F0, r3  ; XREF OUT: 0x0000B1F0:byte_B1F0
  FFF25BE1  59342A            movu.b  2Ah[r3], r4
  FFF25BE4  6475              and     #7, r5
  FFF25BE6  75241F            and     #1Fh, r4
  FFF25BE9  6C55              shll    #5, r5
  FFF25BEB  5754              or      r5, r4
  FFF25BED  C7342A            mov.b   r4, 2Ah[r3]
  FFF25BF0  3F6601            rtsd    #4, r6-r6
