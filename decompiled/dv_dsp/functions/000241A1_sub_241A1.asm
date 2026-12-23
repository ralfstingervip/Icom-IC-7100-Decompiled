; ============================================================================
; Function: sub_241A1
; Address:  0x000241A1 - 0x000241D2 (size=49 bytes, chunks=1)
; Callers (5):
;   <- 0x0002127C (sub_210AF) [Code_Near_Call]
;   <- 0x0002426C (sub_24241) [Code_Near_Call]
;   <- 0x0002427C (sub_24241) [Code_Near_Call]
;   <- 0x00024755 (sub_24734) [Code_Near_Call]
;   <- 0x000258C9 (sub_25824) [Code_Near_Call]
; ============================================================================

sub_241A1:
  ; XREF IN: 0x0002127C(Code_Near_Call), 0x0002426C(Code_Near_Call), 0x0002427C(Code_Near_Call), 0x00024755(Code_Near_Call), 0x000258C9(Code_Near_Call)
  000241A1  2659              sub     T1, AR1
  000241A3  3D02              || mov #0, AC2
  000241A5  2295              mov     AR1, T1
  000241A7  5340              || mov T0, hi(AC0)
  000241A9  76FFE098          mov     #-20h, AR1
  000241AD  5381              || mov AR0, hi(AC1)
  000241AF  122851            cmp     AC2 >= T1, TC2
  000241B2  125890            cmp     T1 >= AR1, TC1
  000241B5  3455              neg     T1
  000241B7  9EF5              xccpart !TC2
  000241B9  76FFE058          mov     #-20h, T1
  000241BD  9EF4              xccpart !TC1
  000241BF  5C05              sfts    AC0, T1
  000241C1  9EF5              xccpart !TC2
  000241C3  5C55              sfts    AC1, T1
  000241C5  9EE5              xccpart TC2
  000241C7  121800            cmp     AC1 >= AC0, TC1
  000241CA  3D04              || mov #0, T0
  000241CC  3C14              mov     #1, T0
  000241CE  9EF4              xccpart !TC1
  000241D0  4804              ret
