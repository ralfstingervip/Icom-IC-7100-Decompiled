; ============================================================================
; Function: sub_269B9
; Address:  0x000269B9 - 0x00026A16 (size=93 bytes, chunks=1)
; Callers (1):
;   <- 0x00016DC3 (sub_16DBA) [Code_Near_Call]
; Callees (2):
;   -> 0x0002B4D3 (sub_2B4D3) [Code_Near_Call]
;   -> 0x00026916 (sub_26916) [Code_Near_Call]
; ============================================================================

sub_269B9:
  ; XREF IN: 0x00016DC3(Code_Near_Call)
  000269B9  5066              psh     T2
  000269BB  50D5              pshboth XAR5
  000269BD  50F5              pshboth XAR7
  000269BF  50E5              pshboth XAR6
  000269C1  F79AFF3F98        add     #-0C1h, mmap(@SP)  ; XREF OUT: 0x0000009A:MMR_SP
  000269C6  EC41DE            amar    *AR2, XAR5
  000269C9  EC01FE            amar    *AR0, XAR7
  000269CC  190CA5            || and #0Ch, T1, AR2
  000269CF  EC00EE            amar    IER0, XAR6  ; XREF OUT: 0x00000000:MMR_IER0
  000269D2  2346              || mov T0, T2
  000269D4  041A21            bcc     loc_269F8, AR2 != #0  ; XREF OUT: 0x000269F8:loc_269F8
  000269D7  EC008E            amar    IER0, XAR0  ; XREF OUT: 0x00000000:MMR_IER0
  000269DA  3DC5              || mov #0Ch, T1
  000269DC  76004848          mov     #48h, T0
  000269E0  6C02B4D3          call    sub_2B4D3  ; XREF OUT: 0x0002B4D3:sub_2B4D3
  000269E4  EC009E            amar    IER0, XAR1  ; XREF OUT: 0x00000000:MMR_IER0
  000269E7  ECA1AE            amar    *AR5, XAR2
  000269EA  ECE18E            amar    *AR7, XAR0
  000269ED  2364              || mov T2, T0
  000269EF  08FF24            call    sub_26916  ; XREF OUT: 0x00026916:sub_26916
  000269F2  A4AD0008          mov     *AR5(#8), T0
  000269F6  4A0F              b       loc_26A07  ; XREF OUT: 0x00026A07:loc_26A07
loc_269F8:
  ; XREF IN: 0x000269D4(Code_Near_Jump)
  000269F8  3C44              mov     #4, T0
  000269FA  E6B700            mov     #0, *AR5(short(#3))
  000269FD  E6B500            mov     #0, *AR5(short(#2))
  00026A00  E6B300            mov     #0, *AR5(short(#1))
  00026A03  C4AD0008          mov     T0, *AR5(#8)
loc_26A07:
  ; XREF IN: 0x000269F6(Code_Near_Jump)
  00026A07  F79A00C198        add     #0C1h, mmap(@SP)  ; XREF OUT: 0x0000009A:MMR_SP
  00026A0C  50E4              popboth XAR6
  00026A0E  50F4              popboth XAR7
  00026A10  50D4              popboth XAR5
  00026A12  5062              pop     T2
  00026A14  4804              ret
