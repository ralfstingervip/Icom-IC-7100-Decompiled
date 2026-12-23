; ============================================================================
; Function: sub_FFF3269A
; Address:  0xFFF3269A - 0xFFF326D1 (size=55 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF2F4AC (sub_FFF2F3DC) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF395DA (sub_FFF395DA) [Code_Near_Call]
;   -> 0xFFF323C2 (sub_FFF323C2) [Code_Near_Call]
;   -> 0xFFF325E7 (sub_FFF325E7) [Code_Near_Call]
; ============================================================================

sub_FFF3269A:
  ; XREF IN: 0xFFF2F4AC(Code_Near_Call)
  FFF3269A  6E68              pushm   r6-r8
  FFF3269C  6080              sub     #8, sp
  FFF3269E  5F44              movu.w  r4, r4
  FFF326A0  EF37              mov.l   r3, r7
  FFF326A2  EF18              mov.l   r1, r8
  FFF326A4  EF26              mov.l   r2, r6
  FFF326A6  75547B            cmp     #7Bh, r4 ; '{'
  FFF326A9  19                bne.s   loc_FFF326B2  ; XREF OUT: 0xFFF326B2:loc_FFF326B2
  FFF326AA  EF01              mov.l   sp, r1
  FFF326AC  052E6F00          bsr.a   sub_FFF395DA  ; XREF OUT: 0xFFF395DA:sub_FFF395DA
  FFF326B0  2E13              bra.b   loc_FFF326C3  ; XREF OUT: 0xFFF326C3:loc_FFF326C3
loc_FFF326B2:
  ; XREF IN: 0xFFF326A9(Code_Near_Jump)
  FFF326B2  FB32F6F10000      mov.l   #byte_F1F6, r3  ; XREF OUT: 0x0000F1F6:byte_F1F6
  FFF326B8  FB22F3F10000      mov.l   #byte_F1F3, r2  ; XREF OUT: 0x0000F1F3:byte_F1F3
  FFF326BE  EF01              mov.l   sp, r1
  FFF326C0  3902FD            bsr.w   sub_FFF323C2  ; XREF OUT: 0xFFF323C2:sub_FFF323C2
loc_FFF326C3:
  ; XREF IN: 0xFFF326B0(Code_Near_Jump)
  FFF326C3  EF04              mov.l   sp, r4
  FFF326C5  EF81              mov.l   r8, r1
  FFF326C7  EF73              mov.l   r7, r3
  FFF326C9  5B62              movu.b  r6, r2
  FFF326CB  391CFF            bsr.w   sub_FFF325E7  ; XREF OUT: 0xFFF325E7:sub_FFF325E7
  FFF326CE  3F6805            rtsd    #14h, r6-r8
