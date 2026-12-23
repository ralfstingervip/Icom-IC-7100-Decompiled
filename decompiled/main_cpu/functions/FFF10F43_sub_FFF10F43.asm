; ============================================================================
; Function: sub_FFF10F43
; Address:  0xFFF10F43 - 0xFFF10F6D (size=42 bytes, chunks=1)
; Callers (2):
;   <- 0xFFF10F79 (sub_FFF10F6D) [Code_Near_Call]
;   <- 0xFFF10FC5 (sub_FFF10FAE) [Code_Near_Call]
; Callees (2):
;   -> 0xFFF373DE (sub_FFF373DE) [Code_Near_Call]
;   -> 0xFFF11A3B (sub_FFF11A3B) [Code_Near_Call]
; ============================================================================

sub_FFF10F43:
  ; XREF IN: 0xFFF10F79(Code_Near_Call), 0xFFF10FC5(Code_Near_Call)
  FFF10F43  7EA6              push.l  r6
  FFF10F45  FB4210040000      mov.l   #byte_410, r4  ; XREF OUT: 0x00000410:byte_410
  FFF10F4B  EF16              mov.l   r1, r6
  FFF10F4D  C341              mov.b   r1, [r4]
  FFF10F4F  058F6402          bsr.a   sub_FFF373DE  ; XREF OUT: 0xFFF373DE:sub_FFF373DE
  FFF10F53  5B66              movu.b  r6, r6
  FFF10F55  05E60A00          bsr.a   sub_FFF11A3B  ; XREF OUT: 0xFFF11A3B:sub_FFF11A3B
  FFF10F59  FB52E8DEF7FF      mov.l   #unk_FFF7DEE8, r5  ; XREF OUT: 0xFFF7DEE8:unk_FFF7DEE8
  FFF10F5F  6C46              shll    #4, r6
  FFF10F61  4B65              add     r6, r5
  FFF10F63  EC54              mov.l   [r5], r4
  FFF10F65  6104              cmp     #0, r4
  FFF10F67  13                beq.s   loc_FFF10F6A  ; XREF OUT: 0xFFF10F6A:loc_FFF10F6A
  FFF10F68  7F14              jsr     r4
loc_FFF10F6A:
  ; XREF IN: 0xFFF10F67(Code_Near_Jump)
  FFF10F6A  3F6601            rtsd    #4, r6-r6
