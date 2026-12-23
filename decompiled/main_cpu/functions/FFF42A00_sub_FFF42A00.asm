; ============================================================================
; Function: sub_FFF42A00
; Address:  0xFFF42A00 - 0xFFF42A39 (size=57 bytes, chunks=1)
; Callers (1):
;   <- 0xFFF429EA (sub_FFF429AC) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF3F6B0 (sub_FFF3F6B0) [Code_Near_Call]
;   -> 0xFFF42A5B (sub_FFF42A5B) [Code_Near_Call]
;   -> 0xFFF04E30 (sub_FFF04E30) [Code_Near_Call]
; ============================================================================

sub_FFF42A00:
  ; XREF IN: 0xFFF429EA(Code_Near_Call)
  FFF42A00  6E69              pushm   r6-r9
  FFF42A02  05AECCFF          bsr.a   sub_FFF3F6B0  ; XREF OUT: 0xFFF3F6B0:sub_FFF3F6B0
  FFF42A06  EF18              mov.l   r1, r8
  FFF42A08  395300            bsr.w   sub_FFF42A5B  ; XREF OUT: 0xFFF42A5B:sub_FFF42A5B
  FFF42A0B  5816              movu.b  [r1], r6
  FFF42A0D  EF17              mov.l   r1, r7
  FFF42A0F  052124FC          bsr.a   sub_FFF04E30  ; XREF OUT: 0xFFF04E30:sub_FFF04E30
  FFF42A13  6609              mov.l   #0, r9
  FFF42A15  4716              cmp     r1, r6
  FFF42A17  211B              bne.b   loc_FFF42A32  ; XREF OUT: 0xFFF42A32:loc_FFF42A32
  FFF42A19  A87C              mov.l   4[r7], r4
  FFF42A1B  4748              cmp     r4, r8
  FFF42A1D  2017              beq.b   loc_FFF42A34  ; XREF OUT: 0xFFF42A34:loc_FFF42A34
  FFF42A1F  EF43              mov.l   r4, r3
  FFF42A21  FD749364          divu    #64h, r3 ; 'd'
  FFF42A25  FF2543            add     r4, r3, r5
  FFF42A28  4758              cmp     r5, r8
  FFF42A2A  2408              bgtu.b  loc_FFF42A32  ; XREF OUT: 0xFFF42A32:loc_FFF42A32
  FFF42A2C  4334              sub     r3, r4
  FFF42A2E  4748              cmp     r4, r8
  FFF42A30  2204              bgeu.b  loc_FFF42A34  ; XREF OUT: 0xFFF42A34:loc_FFF42A34
loc_FFF42A32:
  ; XREF IN: 0xFFF42A17(Code_Near_Jump), 0xFFF42A2A(Code_Near_Jump)
  FFF42A32  6619              mov.l   #1, r9
loc_FFF42A34:
  ; XREF IN: 0xFFF42A1D(Code_Near_Jump), 0xFFF42A30(Code_Near_Jump)
  FFF42A34  EF91              mov.l   r9, r1
  FFF42A36  3F6904            rtsd    #10h, r6-r9
