; ============================================================================
; Function: sub_FFF2C8DA
; Address:  0xFFF2C8DA - 0xFFF2C904 (size=84 bytes, chunks=2)
; Callers (2):
;   <- 0xFFF3CD3A (sub_FFF3CD3A) [Code_Near_Call]
;   <- 0xFFF3CD4C (sub_FFF3CD4C) [Code_Near_Call]
; Callees (3):
;   -> 0xFFF2C8C0 (sub_FFF2C8C0) [Code_Near_Call]
;   -> 0xFFF2BEA3 (sub_FFF2BEA3) [Code_Near_Call]
;   -> 0xFFF2BE08 (sub_FFF2BE08) [Code_Near_Jump]
; ============================================================================

; --- Chunk 0xFFF2C8DA..0xFFF2C904 ---
sub_FFF2C8DA:
  ; XREF IN: 0xFFF3CD3A(Code_Near_Call), 0xFFF3CD4C(Code_Near_Call)
  FFF2C8DA  39E6FF            bsr.w   sub_FFF2C8C0  ; XREF OUT: 0xFFF2C8C0:sub_FFF2C8C0
  FFF2C8DD  6111              cmp     #1, r1
  FFF2C8DF  2922              blt.b   loc_FFF2C901  ; XREF OUT: 0xFFF2C901:loc_FFF2C901
  FFF2C8E1  6141              cmp     #4, r1
  FFF2C8E3  2A1E              bgt.b   loc_FFF2C901  ; XREF OUT: 0xFFF2C901:loc_FFF2C901
  FFF2C8E5  39BEF5            bsr.w   sub_FFF2BEA3  ; XREF OUT: 0xFFF2BEA3:sub_FFF2BEA3
  FFF2C8E8  6101              cmp     #0, r1
  FFF2C8EA  2019              beq.b   loc_FFF2C903  ; XREF OUT: 0xFFF2C903:loc_FFF2C903
  FFF2C8EC  FB4249C30000      mov.l   #byte_C349, r4  ; XREF OUT: 0x0000C349:byte_C349
  FFF2C8F2  5845              movu.b  [r4], r5
  FFF2C8F4  6115              cmp     #1, r5
  FFF2C8F6  210D              bne.b   loc_FFF2C903  ; XREF OUT: 0xFFF2C903:loc_FFF2C903
  FFF2C8F8  F84402            mov.b   #2, [r4]
  FFF2C8FB  754192            mov.l   #-6Eh, r1
  FFF2C8FE  380AF5            bra.w   sub_FFF2BE08  ; XREF OUT: 0xFFF2BE08:sub_FFF2BE08
loc_FFF2C901:
  ; XREF IN: 0xFFF2C8DF(Code_Near_Jump), 0xFFF2C8E3(Code_Near_Jump)
  FFF2C901  2E95              bra.b   loc_FFF2C896  ; XREF OUT: 0xFFF2C896:loc_FFF2C896
loc_FFF2C903:
  ; XREF IN: 0xFFF2C8EA(Code_Near_Jump), 0xFFF2C8F6(Code_Near_Jump)
  FFF2C903  02                rts
; --- Chunk 0xFFF2C896..0xFFF2C8C0 ---
loc_FFF2C896:
  ; XREF IN: 0xFFF2C901(Code_Near_Jump)
  FFF2C896  FB421C1DF8FF      mov.l   #unk_FFF81D1C, r4  ; XREF OUT: 0xFFF81D1C:unk_FFF81D1C
  FFF2C89C  FB5255C30000      mov.l   #byte_C355, r5  ; XREF OUT: 0x0000C355:byte_C355
  FFF2C8A2  C245C813          mov.b   13C8h[r4], [r5]
  FFF2C8A6  C645E81301        mov.b   13E8h[r4], 1[r5]
  FFF2C8AB  C645081402        mov.b   1408h[r4], 2[r5]
  FFF2C8B0  C645281403        mov.b   1428h[r4], 3[r5]
  FFF2C8B5  C645481404        mov.b   1448h[r4], 4[r5]
  FFF2C8BA  C645681405        mov.b   1468h[r4], 5[r5]
  FFF2C8BF  02                rts
