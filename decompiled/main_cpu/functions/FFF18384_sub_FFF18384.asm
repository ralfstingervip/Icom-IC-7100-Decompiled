; ============================================================================
; Function: sub_FFF18384
; Address:  0xFFF18384 - 0xFFF183A9 (size=37 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF1836A (sub_FFF18362) [Code_Near_Call]
; Callees (1):
;   -> 0xFFF1AB9A (sub_FFF1AB9A) [Code_Near_Jump]
; ============================================================================

sub_FFF18384:
  ; XREF IN: 0xFFF1836A(Code_Near_Call)
  FFF18384  5B15              movu.b  r1, r5
  FFF18386  6105              cmp     #0, r5
  FFF18388  1C                bne.s   loc_FFF1838C  ; XREF OUT: 0xFFF1838C:loc_FFF1838C
  FFF18389  6615              mov.l   #1, r5
  FFF1838B  08                bra.s   loc_FFF18393  ; XREF OUT: 0xFFF18393:loc_FFF18393
loc_FFF1838C:
  ; XREF IN: 0xFFF18388(Code_Near_Jump)
  FFF1838C  7555FF            cmp     #-1, r5
  FFF1838F  1C                bne.s   loc_FFF18393  ; XREF OUT: 0xFFF18393:loc_FFF18393
  FFF18390  7545FE            mov.l   #-2, r5
loc_FFF18393:
  ; XREF IN: 0xFFF1838B(Code_Near_Jump), 0xFFF1838F(Code_Near_Jump)
  FFF18393  6015              sub     #1, r5
  FFF18395  FB32C489F8FF      mov.l   #unk_FFF889C4, r3  ; XREF OUT: 0xFFF889C4:unk_FFF889C4
  FFF1839B  FB22BE89F8FF      mov.l   #unk_FFF889BE, r2  ; XREF OUT: 0xFFF889BE:unk_FFF889BE
  FFF183A1  5B51              movu.b  r5, r1
  FFF183A3  6634              mov.l   #3, r4
  FFF183A5  04F52700          bra.a   sub_FFF1AB9A  ; XREF OUT: 0xFFF1AB9A:sub_FFF1AB9A
