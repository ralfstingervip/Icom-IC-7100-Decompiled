; ============================================================================
; Function: sub_FFFFC35C
; Address:  0xFFFFC35C - 0xFFFFC39D (size=65 bytes, chunks=1)
; Callers (2):
;   <- 0xFFFFC3A1 (sub_FFFFC39D) [Code_Near_Call]
;   <- 0xFFFFC3AE (sub_FFFFC39D) [Code_Near_Call]
; ============================================================================

sub_FFFFC35C:
  ; XREF IN: 0xFFFFC3A1(Code_Near_Call), 0xFFFFC3AE(Code_Near_Call)
  FFFFC35C  EF14              mov.l   r1, r4
  FFFFC35E  6601              mov.l   #0, r1
  FFFFC360  EF13              mov.l   r1, r3
  FFFFC362  5B22              movu.b  r2, r2
  FFFFC364  2E34              bra.b   loc_FFFFC398  ; XREF OUT: 0xFFFFC398:loc_FFFFC398
loc_FFFFC366:
  ; XREF IN: 0xFFFFC39A(Code_Near_Jump)
  FFFFC366  FD3845            movu.b  [r4+], r5
  FFFFC369  6C41              shll    #4, r1
  FFFFC36B  755530            cmp     #30h, r5 ; '0'
  FFFFC36E  290E              blt.b   loc_FFFFC37C  ; XREF OUT: 0xFFFFC37C:loc_FFFFC37C
  FFFFC370  755539            cmp     #39h, r5 ; '9'
  FFFFC373  2A09              bgt.b   loc_FFFFC37C  ; XREF OUT: 0xFFFFC37C:loc_FFFFC37C
  FFFFC375  4B51              add     r5, r1
  FFFFC377  7111D0            add     #-30h, r1, r1
  FFFFC37A  2E1C              bra.b   loc_FFFFC396  ; XREF OUT: 0xFFFFC396:loc_FFFFC396
loc_FFFFC37C:
  ; XREF IN: 0xFFFFC36E(Code_Near_Jump), 0xFFFFC373(Code_Near_Jump)
  FFFFC37C  75552D            cmp     #2Dh, r5 ; '-'
  FFFFC37F  2017              beq.b   loc_FFFFC396  ; XREF OUT: 0xFFFFC396:loc_FFFFC396
  FFFFC381  75552E            cmp     #2Eh, r5 ; '.'
  FFFFC384  2012              beq.b   loc_FFFFC396  ; XREF OUT: 0xFFFFC396:loc_FFFFC396
  FFFFC386  755541            cmp     #41h, r5 ; 'A'
  FFFFC389  200D              beq.b   loc_FFFFC396  ; XREF OUT: 0xFFFFC396:loc_FFFFC396
  FFFFC38B  75554A            cmp     #4Ah, r5 ; 'J'
  FFFFC38E  10                beq.s   loc_FFFFC396  ; XREF OUT: 0xFFFFC396:loc_FFFFC396
  FFFFC38F  755545            cmp     #45h, r5 ; 'E'
  FFFFC392  14                beq.s   loc_FFFFC396  ; XREF OUT: 0xFFFFC396:loc_FFFFC396
  FFFFC393  6601              mov.l   #0, r1
  FFFFC395  02                rts
loc_FFFFC396:
  ; XREF IN: 0xFFFFC37A(Code_Near_Jump), 0xFFFFC37F(Code_Near_Jump), 0xFFFFC384(Code_Near_Jump), 0xFFFFC389(Code_Near_Jump), 0xFFFFC38E(Code_Near_Jump), 0xFFFFC392(Code_Near_Jump)
  FFFFC396  6213              add     #1, r3
loc_FFFFC398:
  ; XREF IN: 0xFFFFC364(Code_Near_Jump)
  FFFFC398  4723              cmp     r2, r3
  FFFFC39A  29CC              blt.b   loc_FFFFC366  ; XREF OUT: 0xFFFFC366:loc_FFFFC366
  FFFFC39C  02                rts
