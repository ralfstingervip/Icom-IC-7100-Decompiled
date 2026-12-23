; ============================================================================
; Function: sub_2B420
; Address:  0x0002B420 - 0x0002B463 (size=67 bytes, chunks=1)
; Callers (1):
;   <- 0x00025140 (sub_250C6) [Code_Near_Call]
; Callees (2):
;   -> 0x0002A937 (sub_2A937) [Code_Near_Call]
;   -> 0x0002A9F6 (sub_2A9F6) [Code_Near_Call]
; ============================================================================

sub_2B420:
  ; XREF IN: 0x00025140(Code_Near_Call)
  0002B420  5066              psh     T2
  0002B422  50D5              pshboth XAR5
  0002B424  4EFF              aadd    #-1, SP
  0002B426  EC01DE            amar    *AR0, XAR5
  0002B429  2356              || mov T1, T2
  0002B42B  6C02A937          call    sub_2A937  ; XREF OUT: 0x0002A937:sub_2A937
  0002B42F  04041F            bcc     loc_2B451, T0 == #0  ; XREF OUT: 0x0002B451:loc_2B451
  0002B432  3C1A              mov     #1, AR2
  0002B434  7C000194          sub     #1, T0, AR1
  0002B438  12A894            cmpu    AR2 >= AR1, TC1
  0002B43B  E6A1A6            mov     #-5Ah, *AR5
  0002B43E  9EF4              xccpart !TC1
  0002B440  3C04              mov     #0, T0
  0002B442  9EF4              xccpart !TC1
  0002B444  047414            bcc     loc_2B45B, !TC1  ; XREF OUT: 0x0002B45B:loc_2B45B
  0002B447  7A08000A          mov     #800h << #16, AC0
  0002B44B  5361              || mov T2, hi(AC1)
  0002B44D  2410              add     AC1, AC0
  0002B44F  4406              mov     hi(AC0), T2
loc_2B451:
  ; XREF IN: 0x0002B42F(Code_Near_Jump)
  0002B451  2264              mov     T2, T0
  0002B453  6C02A9F6          call    sub_2A9F6  ; XREF OUT: 0x0002A9F6:sub_2A9F6
  0002B457  C4A1              mov     T0, *AR5
  0002B459  3D14              || mov #1, T0
loc_2B45B:
  ; XREF IN: 0x0002B444(Code_Near_Jump)
  0002B45B  4E01              aadd    #1, SP
  0002B45D  50D4              popboth XAR5
  0002B45F  5062              pop     T2
  0002B461  4804              ret
