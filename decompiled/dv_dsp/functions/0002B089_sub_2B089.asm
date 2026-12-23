; ============================================================================
; Function: sub_2B089
; Address:  0x0002B089 - 0x0002B0A8 (size=31 bytes, chunks=1)
; Callers (5):
;   <- 0x0002B0B9 (sub_2B0A8) [Code_Near_Call]
;   <- 0x0002B0DB (sub_2B0A8) [Code_Near_Call]
;   <- 0x0002B0ED (sub_2B0A8) [Code_Near_Call]
;   <- 0x0002B10F (sub_2B0A8) [Code_Near_Call]
;   <- 0x0002B124 (sub_2B0A8) [Code_Near_Call]
; ============================================================================

sub_2B089:
  ; XREF IN: 0x0002B0B9(Code_Near_Call), 0x0002B0DB(Code_Near_Call), 0x0002B0ED(Code_Near_Call), 0x0002B10F(Code_Near_Call), 0x0002B124(Code_Near_Call)
  0002B089  04341A            bcc     locret_2B0A6, T0 <= #0  ; XREF OUT: 0x0002B0A6:locret_2B0A6
  0002B08C  6695              bcc     loc_2B09B, T1 != #0  ; XREF OUT: 0x0002B09B:loc_2B09B
  0002B08E  7C0001A4          sub     #1, T0, AR2
  0002B092  52AC              mov     AR2, CSR
  0002B094  4800              rpt     CSR
  0002B096  800494            mov     *AR0+, *AR1+
  0002B099  4A0B              b       locret_2B0A6  ; XREF OUT: 0x0002B0A6:locret_2B0A6
loc_2B09B:
  ; XREF IN: 0x0002B08C(Code_Near_Jump)
  0002B09B  7C0001A4          sub     #1, T0, AR2
  0002B09F  52AC              mov     AR2, CSR
  0002B0A1  4800              rpt     CSR
  0002B0A3  802414            mov     *AR1+, *AR0+
locret_2B0A6:
  ; XREF IN: 0x0002B089(Code_Near_Jump), 0x0002B099(Code_Near_Jump)
  0002B0A6  4804              ret
