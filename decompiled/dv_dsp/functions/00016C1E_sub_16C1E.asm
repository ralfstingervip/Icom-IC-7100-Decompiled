; ============================================================================
; Function: sub_16C1E
; Address:  0x00016C1E - 0x00016C3E (size=32 bytes, chunks=1)
; Callers (1):
;   <- 0x000163A4 (sub_1638A) [Code_Near_Call]
; Callees (4):
;   -> 0x00016A20 (sub_16A20) [Code_Near_Call]
;   -> 0x00016A5A (sub_16A5A) [Code_Near_Call]
;   -> 0x00016A52 (sub_16A52) [Code_Near_Call]
;   -> 0x00016BF5 (sub_16BF5) [Code_Near_Call]
; ============================================================================

sub_16C1E:
  ; XREF IN: 0x000163A4(Code_Near_Call)
  00016C1E  4EFF              aadd    #-1, SP
  00016C20  6C016A20          call    sub_16A20  ; XREF OUT: 0x00016A20:sub_16A20
  00016C24  6C016A5A          call    sub_16A5A  ; XREF OUT: 0x00016A5A:sub_16A5A
  00016C28  6C016A52          call    sub_16A52  ; XREF OUT: 0x00016A52:sub_16A52
  00016C2C  B403              amar    *AR0+
  00016C2E  A003              mov     *AR0+, AC0
  00016C30  A101              mov     *AR0, AC1
  00016C32  101101            or      AC1 << #1, AC0
  00016C35  2204              mov     AC0, T0
  00016C37  08FFBB            call    sub_16BF5  ; XREF OUT: 0x00016BF5:sub_16BF5
  00016C3A  4E01              aadd    #1, SP
  00016C3C  4804              ret
