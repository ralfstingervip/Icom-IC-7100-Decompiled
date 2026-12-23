; ============================================================================
; Function: sub_20000382
; Address:  0x20000382 - 0x200003A4 (size=34 bytes, chunks=1)
; Callers (4):
;   <- 0x200003E8 (sub_200003E4) [Code_Near_Call]
;   <- 0x200003F0 (sub_200003E4) [Code_Near_Call]
;   <- 0x20000404 (sub_20000400) [Code_Near_Call]
;   <- 0x2000040C (sub_20000400) [Code_Near_Call]
; ============================================================================

sub_20000382:
  ; XREF IN: 0x200003E8(Code_Near_Call), 0x200003F0(Code_Near_Call), 0x20000404(Code_Near_Call), 0x2000040C(Code_Near_Call)
  20000382  0420              MOVS    R0, #4
  20000384  1549              LDR     R1, =FLASH_SR  ; XREF OUT: 0x200003DC:off_200003DC, 0x4002200C:FLASH_SR
  20000386  0A68              LDR     R2, [R1]  ; XREF OUT: 0x4002200C:FLASH_SR
  20000388  D207              LSLS    R2, R2, #0x1F
  2000038A  01D5              BPL     loc_20000390  ; XREF OUT: 0x20000390:loc_20000390
  2000038C  0120              MOVS    R0, #1
  2000038E  7047              BX      LR
loc_20000390:
  ; XREF IN: 0x2000038A(Code_Near_Jump)
  20000390  0A68              LDR     R2, [R1]  ; XREF OUT: 0x4002200C:FLASH_SR
  20000392  5207              LSLS    R2, R2, #0x1D
  20000394  01D5              BPL     loc_2000039A  ; XREF OUT: 0x2000039A:loc_2000039A
  20000396  0220              MOVS    R0, #2
  20000398  7047              BX      LR
loc_2000039A:
  ; XREF IN: 0x20000394(Code_Near_Jump)
  2000039A  0968              LDR     R1, [R1]  ; XREF OUT: 0x4002200C:FLASH_SR
  2000039C  C906              LSLS    R1, R1, #0x1B
  2000039E  48BF              IT MI
  200003A0  0320              MOVMI   R0, #3
  200003A2  7047              BX      LR
