; ============================================================================
; Function: sub_FFF373A9
; Address:  0xFFF373A9 - 0xFFF373DE (size=53 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF3792D (sub_FFF378AF) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF3755C (sub_FFF3755C) [Code_Near_Call]
; ============================================================================

sub_FFF373A9:
  ; XREF IN: 0xFFF3792D(Code_Near_Call)
  FFF373A9  7EA6              push.l  r6
  FFF373AB  FB22AC070000      mov.l   #byte_7AC, r2  ; XREF OUT: 0x000007AC:byte_7AC
  FFF373B1  5824              movu.b  [r2], r4
  FFF373B3  FB521CFEF7FF      mov.l   #unk_FFF7FE1C, r5  ; XREF OUT: 0xFFF7FE1C:unk_FFF7FE1C
  FFF373B9  751430            mul     #30h, r4 ; '0'
  FFF373BC  4B45              add     r4, r5
  FFF373BE  EC54              mov.l   [r5], r4
  FFF373C0  EF16              mov.l   r1, r6
  FFF373C2  6104              cmp     #0, r4
  FFF373C4  13                beq.s   loc_FFF373C7  ; XREF OUT: 0xFFF373C7:loc_FFF373C7
  FFF373C5  7F14              jsr     r4
loc_FFF373C7:
  ; XREF IN: 0xFFF373C4(Code_Near_Jump)
  FFF373C7  FB22AC070000      mov.l   #byte_7AC, r2  ; XREF OUT: 0x000007AC:byte_7AC
  FFF373CD  C72694            mov.b   r6, 94h[r2]
  FFF373D0  FB129C73F3FF      mov.l   #sub_FFF3739C, r1  ; XREF OUT: 0xFFF3739C:sub_FFF3739C
  FFF373D6  398601            bsr.w   sub_FFF3755C  ; XREF OUT: 0xFFF3755C:sub_FFF3755C
  FFF373D9  6611              mov.l   #1, r1
  FFF373DB  3F6601            rtsd    #4, r6-r6
