; ============================================================================
; Function: sub_24585
; Address:  0x00024585 - 0x000245B6 (size=49 bytes, chunks=1)
; Callers (10):
;   <- 0x0002018C (sub_20144) [Code_Near_Call]
;   <- 0x0002019B (sub_20144) [Code_Near_Call]
;   <- 0x00020220 (sub_201FE) [Code_Near_Call]
;   <- 0x00020231 (sub_201FE) [Code_Near_Call]
;   <- 0x000206EC (sub_20500) [Code_Near_Call]
;   <- 0x00023DE7 (sub_23CEF) [Code_Near_Call]
;   <- 0x00023DFF (sub_23CEF) [Code_Near_Call]
;   <- 0x00023E75 (sub_23CEF) [Code_Near_Call]
;   <- 0x00023E9A (sub_23CEF) [Code_Near_Call]
;   <- 0x000247E0 (sub_24778) [Code_Near_Call]
; ============================================================================

sub_24585:
  ; XREF IN: 0x0002018C(Code_Near_Call), 0x0002019B(Code_Near_Call), 0x00020220(Code_Near_Call), 0x00020231(Code_Near_Call), 0x000206EC(Code_Near_Call), 0x00023DE7(Code_Near_Call), 0x00023DFF(Code_Near_Call), 0x00023E75(Code_Near_Call), ... (+2)
  00024585  2659              sub     T1, AR1
  00024587  3D02              || mov #0, AC2
  00024589  2295              mov     AR1, T1
  0002458B  5340              || mov T0, hi(AC0)
  0002458D  76FFE098          mov     #-20h, AR1
  00024591  5381              || mov AR0, hi(AC1)
  00024593  122851            cmp     AC2 >= T1, TC2
  00024596  125890            cmp     T1 >= AR1, TC1
  00024599  3455              neg     T1
  0002459B  9EF5              xccpart !TC2
  0002459D  76FFE058          mov     #-20h, T1
  000245A1  9EF4              xccpart !TC1
  000245A3  5C05              sfts    AC0, T1
  000245A5  9EF5              xccpart !TC2
  000245A7  5C55              sfts    AC1, T1
  000245A9  9EE5              xccpart TC2
  000245AB  120810            cmp     AC0 >= AC1, TC1
  000245AE  3D04              || mov #0, T0
  000245B0  3C14              mov     #1, T0
  000245B2  9EF4              xccpart !TC1
  000245B4  4804              ret
