; ============================================================================
; Function: sub_12E99
; Address:  0x00012E99 - 0x00012EBC (size=35 bytes, chunks=1)
; Callers (12):
;   <- 0x00012F2A (sub_12EBC) [Code_Near_Call]
;   <- 0x00012F93 (sub_12EBC) [Code_Near_Call]
;   <- 0x00012FC4 (sub_12EBC) [Code_Near_Call]
;   <- 0x00013002 (sub_12EBC) [Code_Near_Call]
;   <- 0x00013056 (sub_12EBC) [Code_Near_Call]
;   <- 0x000130BD (sub_12EBC) [Code_Near_Call]
;   <- 0x00013108 (sub_12EBC) [Code_Near_Call]
;   <- 0x0001315F (sub_12EBC) [Code_Near_Call]
;   <- 0x00013190 (sub_12EBC) [Code_Near_Call]
;   <- 0x00013207 (sub_12EBC) [Code_Near_Call]
;   <- 0x0001321D (sub_12EBC) [Code_Near_Call]
;   <- 0x0001330F (sub_12EBC) [Code_Near_Call]
; Callees (1):
;   -> 0x00016437 (sub_16437) [Code_Near_Call]
; ============================================================================

sub_12E99:
  ; XREF IN: 0x00012F2A(Code_Near_Call), 0x00012F93(Code_Near_Call), 0x00012FC4(Code_Near_Call), 0x00013002(Code_Near_Call), 0x00013056(Code_Near_Call), 0x000130BD(Code_Near_Call), 0x00013108(Code_Near_Call), 0x0001315F(Code_Near_Call), ... (+4)
  00012E99  4EFF              aadd    #-1, SP
  00012E9B  7A00000A          mov     #0 << #16, AC0
  00012E9F  7DFFFF14          and     #0FFFFh, T0, AC1
  00012EA3  7E527600          or      #5276h, AC0, AC0
  00012EA7  2410              add     AC1, AC0
  00012EA9  900B              mov     AC0, XAR3
  00012EAB  A061              mov     *AR3, AC0
  00012EAD  18FF50            and     #0FFh, AC0, T1
  00012EB0  76FF0040          bfxtr   #0FF00h, AC0, T0
  00012EB4  6C016437          call    sub_16437  ; XREF OUT: 0x00016437:sub_16437
  00012EB8  4E01              aadd    #1, SP
  00012EBA  4804              ret
