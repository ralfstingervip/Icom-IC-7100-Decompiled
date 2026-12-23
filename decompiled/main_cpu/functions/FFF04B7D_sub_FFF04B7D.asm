; ============================================================================
; Function: sub_FFF04B7D
; Address:  0xFFF04B7D - 0xFFF04BC4 (size=71 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1BB8A (sub_FFF1B9B1) [Code_Near_Call]
; ============================================================================

sub_FFF04B7D:
  ; XREF IN: 0xFFF1BB8A(Code_Near_Call)
  FFF04B7D  6E67              pushm   r6-r7
  FFF04B7F  FB722574F9FF      mov.l   #unk_FFF97425, r7  ; XREF OUT: 0xFFF97425:unk_FFF97425
  FFF04B85  FB627EC10000      mov.l   #byte_C17E, r6  ; XREF OUT: 0x0000C17E:byte_C17E
  FFF04B8B  71720C            add     #0Ch, r7, r2
  FFF04B8E  71610C            add     #0Ch, r6, r1
  FFF04B91  6633              mov.l   #3, r3
  FFF04B93  7F8F              smovf
  FFF04B95  71720F            add     #0Fh, r7, r2
  FFF04B98  71610F            add     #0Fh, r6, r1
  FFF04B9B  6633              mov.l   #3, r3
  FFF04B9D  7F8F              smovf
  FFF04B9F  717212            add     #12h, r7, r2
  FFF04BA2  716112            add     #12h, r6, r1
  FFF04BA5  6633              mov.l   #3, r3
  FFF04BA7  7F8F              smovf
  FFF04BA9  FB423A74F9FF      mov.l   #unk_FFF9743A, r4  ; XREF OUT: 0xFFF9743A:unk_FFF9743A
  FFF04BAF  FB5293C10000      mov.l   #byte_C193, r5  ; XREF OUT: 0x0000C193:byte_C193
  FFF04BB5  C5450404          mov.b   4[r4], 4[r5]
  FFF04BB9  C5450505          mov.b   5[r4], 5[r5]
  FFF04BBD  C5450606          mov.b   6[r4], 6[r5]
  FFF04BC1  3F6702            rtsd    #8, r6-r7
