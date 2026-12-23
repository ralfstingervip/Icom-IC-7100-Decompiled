; ============================================================================
; Function: sub_165CE
; Address:  0x000165CE - 0x000165FE (size=48 bytes, chunks=1)
; Callers (2):
;   <- 0x00013DBF (sub_13D96) [Code_Near_Call]
;   <- 0x000141E5 (sub_14198) [Code_Near_Call]
; ============================================================================

sub_165CE:
  ; XREF IN: 0x00013DBF(Code_Near_Call), 0x000141E5(Code_Near_Call)
  000165CE  9080              mov     XAR0, AC0
  000165D0  2241              mov     T0, AC1
  000165D2  76FFF891          bfxtr   #0FFF8h, AC1, AR1
  000165D6  7DFFFF29          and     #0FFFFh, AR1, AC2
  000165DA  2420              add     AC2, AC0
  000165DC  900B              mov     AC0, XAR3
  000165DE  7A00000A          mov     #0 << #16, AC0
  000165E2  3719              || not AC1, AR1
  000165E4  7E526600          or      #5266h, AC0, AC0
  000165E8  180719            and     #7, AR1, AC1
  000165EB  2410              add     AC1, AC0
  000165ED  900A              mov     AC0, XAR2
  000165EF  AA41              mov     *AR2, AR2
  000165F1  DA619A            or      *AR3, AR2, AR1
  000165F4  36AA              not     AR2
  000165F6  28A9              and     AR2, AR1
  000165F8  9E85              xccpart T1 == #0
  000165FA  C961              mov     AR1, *AR3
  000165FC  4804              ret
