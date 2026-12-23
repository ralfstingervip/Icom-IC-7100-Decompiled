; ============================================================================
; Function: sub_FFF3D3B5
; Address:  0xFFF3D3B5 - 0xFFF3D413 (size=94 bytes, chunks=1)
; Callers (3):
;   <- 0xFFF3D440 (sub_FFF3D413) [Code_Near_Call]
;   <- 0xFFF3DB3A (sub_FFF3DAA5) [Code_Near_Call]
;   <- 0xFFF3DB48 (sub_FFF3DAA5) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF3D3A3 (sub_FFF3D3A3) [Code_Near_Call]
; ============================================================================

sub_FFF3D3B5:
  ; XREF IN: 0xFFF3D440(Code_Near_Call), 0xFFF3DB3A(Code_Near_Call), 0xFFF3DB48(Code_Near_Call)
  FFF3D3B5  5B11              movu.b  r1, r1
  FFF3D3B7  39ECFF            bsr.w   sub_FFF3D3A3  ; XREF OUT: 0xFFF3D3A3:sub_FFF3D3A3
  FFF3D3BA  755130            cmp     #30h, r1 ; '0'
  FFF3D3BD  291E              blt.b   loc_FFF3D3DB  ; XREF OUT: 0xFFF3D3DB:loc_FFF3D3DB
  FFF3D3BF  755139            cmp     #39h, r1 ; '9'
  FFF3D3C2  2A19              bgt.b   loc_FFF3D3DB  ; XREF OUT: 0xFFF3D3DB:loc_FFF3D3DB
  FFF3D3C4  FB32E0360000      mov.l   #byte_36E0, r3  ; XREF OUT: 0x000036E0:byte_36E0
  FFF3D3CA  5835              movu.b  [r3], r5
  FFF3D3CC  7114D0            add     #-30h, r1, r4
  FFF3D3CF  6105              cmp     #0, r5
  FFF3D3D1  15                beq.s   loc_FFF3D3D6  ; XREF OUT: 0xFFF3D3D6:loc_FFF3D3D6
  FFF3D3D2  EF45              mov.l   r4, r5
  FFF3D3D4  2E33              bra.b   loc_FFF3D407  ; XREF OUT: 0xFFF3D407:loc_FFF3D407
loc_FFF3D3D6:
  ; XREF IN: 0xFFF3D3D1(Code_Near_Jump)
  FFF3D3D6  71450A            add     #0Ah, r4, r5
  FFF3D3D9  2E2E              bra.b   loc_FFF3D407  ; XREF OUT: 0xFFF3D407:loc_FFF3D407
loc_FFF3D3DB:
  ; XREF IN: 0xFFF3D3BD(Code_Near_Jump), 0xFFF3D3C2(Code_Near_Jump)
  FFF3D3DB  755141            cmp     #41h, r1 ; 'A'
  FFF3D3DE  291F              blt.b   loc_FFF3D3FD  ; XREF OUT: 0xFFF3D3FD:loc_FFF3D3FD
  FFF3D3E0  75515A            cmp     #5Ah, r1 ; 'Z'
  FFF3D3E3  2A1A              bgt.b   loc_FFF3D3FD  ; XREF OUT: 0xFFF3D3FD:loc_FFF3D3FD
  FFF3D3E5  FB32E0360000      mov.l   #byte_36E0, r3  ; XREF OUT: 0x000036E0:byte_36E0
  FFF3D3EB  B03D              movu.b  1[r3], r5
  FFF3D3ED  7114BF            add     #-41h, r1, r4
  FFF3D3F0  6105              cmp     #0, r5
  FFF3D3F2  1E                bne.s   loc_FFF3D3F8  ; XREF OUT: 0xFFF3D3F8:loc_FFF3D3F8
  FFF3D3F3  714514            add     #14h, r4, r5
  FFF3D3F6  2E11              bra.b   loc_FFF3D407  ; XREF OUT: 0xFFF3D407:loc_FFF3D407
loc_FFF3D3F8:
  ; XREF IN: 0xFFF3D3F2(Code_Near_Jump)
  FFF3D3F8  71452E            add     #2Eh, r4, r5 ; '.'
  FFF3D3FB  2E0C              bra.b   loc_FFF3D407  ; XREF OUT: 0xFFF3D407:loc_FFF3D407
loc_FFF3D3FD:
  ; XREF IN: 0xFFF3D3DE(Code_Near_Jump), 0xFFF3D3E3(Code_Near_Jump)
  FFF3D3FD  754549            mov.l   #49h, r5 ; 'I'
  FFF3D400  755120            cmp     #20h, r1 ; ' '
  FFF3D403  1C                bne.s   loc_FFF3D407  ; XREF OUT: 0xFFF3D407:loc_FFF3D407
  FFF3D404  754548            mov.l   #48h, r5 ; 'H'
loc_FFF3D407:
  ; XREF IN: 0xFFF3D3D4(Code_Near_Jump), 0xFFF3D3D9(Code_Near_Jump), 0xFFF3D3F6(Code_Near_Jump), 0xFFF3D3FB(Code_Near_Jump), 0xFFF3D403(Code_Near_Jump)
  FFF3D407  FB4294CAF9FF      mov.l   #unk_FFF9CA94, r4  ; XREF OUT: 0xFFF9CA94:unk_FFF9CA94
  FFF3D40D  5B55              movu.b  r5, r5
  FFF3D40F  FEC541            movu.b  [r5, r4], r1
  FFF3D412  02                rts
