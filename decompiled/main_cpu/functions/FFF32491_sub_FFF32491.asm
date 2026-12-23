; ============================================================================
; Function: sub_FFF32491
; Address:  0xFFF32491 - 0xFFF324C6 (size=53 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF2F494 (sub_FFF2F3DC) [Code_Near_Call]
;   <- 0xFFF2F49D (sub_FFF2F3DC) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF395DA (sub_FFF395DA) [Code_Near_Call]
;   -> 0xFFF323C2 (sub_FFF323C2) [Code_Near_Call]
;   -> 0xFFF32403 (sub_FFF32403) [Code_Near_Call]
; ============================================================================

sub_FFF32491:
  ; XREF IN: 0xFFF2F494(Code_Near_Call), 0xFFF2F49D(Code_Near_Call)
  FFF32491  6E67              pushm   r6-r7
  FFF32493  6080              sub     #8, sp
  FFF32495  5F33              movu.w  r3, r3
  FFF32497  EF17              mov.l   r1, r7
  FFF32499  EF26              mov.l   r2, r6
  FFF3249B  75537E            cmp     #7Eh, r3 ; '~'
  FFF3249E  19                bne.s   loc_FFF324A7  ; XREF OUT: 0xFFF324A7:loc_FFF324A7
  FFF3249F  EF01              mov.l   sp, r1
  FFF324A1  05397100          bsr.a   sub_FFF395DA  ; XREF OUT: 0xFFF395DA:sub_FFF395DA
  FFF324A5  2E13              bra.b   loc_FFF324B8  ; XREF OUT: 0xFFF324B8:loc_FFF324B8
loc_FFF324A7:
  ; XREF IN: 0xFFF3249E(Code_Near_Jump)
  FFF324A7  FB32F6F10000      mov.l   #byte_F1F6, r3  ; XREF OUT: 0x0000F1F6:byte_F1F6
  FFF324AD  FB22F3F10000      mov.l   #byte_F1F3, r2  ; XREF OUT: 0x0000F1F3:byte_F1F3
  FFF324B3  EF01              mov.l   sp, r1
  FFF324B5  390DFF            bsr.w   sub_FFF323C2  ; XREF OUT: 0xFFF323C2:sub_FFF323C2
loc_FFF324B8:
  ; XREF IN: 0xFFF324A5(Code_Near_Jump)
  FFF324B8  EF03              mov.l   sp, r3
  FFF324BA  6614              mov.l   #1, r4
  FFF324BC  EF71              mov.l   r7, r1
  FFF324BE  5B62              movu.b  r6, r2
  FFF324C0  3943FF            bsr.w   sub_FFF32403  ; XREF OUT: 0xFFF32403:sub_FFF32403
  FFF324C3  3F6704            rtsd    #10h, r6-r7
