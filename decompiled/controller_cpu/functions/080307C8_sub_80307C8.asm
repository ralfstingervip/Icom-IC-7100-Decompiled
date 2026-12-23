; ============================================================================
; Function: sub_80307C8
; Address:  0x080307C8 - 0x08030ABA (size=754 bytes, chunks=1)
; Callers (4):
;   <- 0x08030ADC (sub_8030ABA) [Code_Near_Call]
;   <- 0x08030AE4 (sub_8030ABA) [Code_Near_Call]
;   <- 0x08030B18 (sub_8030ABA) [Code_Near_Call]
;   <- 0x08030B22 (sub_8030ABA) [Code_Near_Call]
; ============================================================================

sub_80307C8:
  ; XREF IN: 0x08030ADC(Code_Near_Call), 0x08030AE4(Code_Near_Call), 0x08030B18(Code_Near_Call), 0x08030B22(Code_Near_Call)
  080307C8  30B4              PUSH    {R4,R5}
  080307CA  0024              MOVS    R4, #0
  080307CC  DFF88418          LDR.W   R1, =dword_40011008  ; XREF OUT: 0x08031054:off_8031054, 0x40011008:dword_40011008
  080307D0  4FF48072          MOV.W   R2, #0x100
  080307D4  CA60              STR     R2, [R1,#(dword_40011014 - 0x40011008)]  ; XREF OUT: 0x40011014:dword_40011014
  080307D6  4FF40055          MOV.W   R5, #0x2000
  080307DA  8D60              STR     R5, [R1,#(dword_40011010 - 0x40011008)]  ; XREF OUT: 0x40011010:dword_40011010
  080307DC  00BF              NOP
  080307DE  00BF              NOP
  080307E0  4FF40063          MOV.W   R3, #0x800
  080307E4  8B60              STR     R3, [R1,#(dword_40011010 - 0x40011008)]  ; XREF OUT: 0x40011010:dword_40011010
  080307E6  00BF              NOP
  080307E8  00BF              NOP
  080307EA  00BF              NOP
  080307EC  00BF              NOP
  080307EE  00BF              NOP
  080307F0  00BF              NOP
  080307F2  00BF              NOP
  080307F4  CB60              STR     R3, [R1,#(dword_40011014 - 0x40011008)]  ; XREF OUT: 0x40011014:dword_40011014
  080307F6  00BF              NOP
  080307F8  00BF              NOP
  080307FA  00BF              NOP
  080307FC  00BF              NOP
  080307FE  0028              CMP     R0, #0
  08030800  0CBF              ITE EQ
  08030802  8D60              STREQ   R5, [R1,#(dword_40011010 - 0x40011008)]  ; XREF OUT: 0x40011010:dword_40011010
  08030804  CD60              STRNE   R5, [R1,#(dword_40011014 - 0x40011008)]  ; XREF OUT: 0x40011014:dword_40011014
  08030806  00BF              NOP
  08030808  00BF              NOP
  0803080A  8B60              STR     R3, [R1,#(dword_40011010 - 0x40011008)]  ; XREF OUT: 0x40011010:dword_40011010
  0803080C  00BF              NOP
  0803080E  00BF              NOP
  08030810  00BF              NOP
  08030812  00BF              NOP
  08030814  00BF              NOP
  08030816  00BF              NOP
  08030818  00BF              NOP
  0803081A  CB60              STR     R3, [R1,#(dword_40011014 - 0x40011008)]  ; XREF OUT: 0x40011014:dword_40011014
  0803081C  00BF              NOP
  0803081E  00BF              NOP
  08030820  00BF              NOP
  08030822  00BF              NOP
  08030824  CD60              STR     R5, [R1,#(dword_40011014 - 0x40011008)]  ; XREF OUT: 0x40011014:dword_40011014
  08030826  00BF              NOP
  08030828  00BF              NOP
  0803082A  8B60              STR     R3, [R1,#(dword_40011010 - 0x40011008)]  ; XREF OUT: 0x40011010:dword_40011010
  0803082C  00BF              NOP
  0803082E  00BF              NOP
  08030830  00BF              NOP
  08030832  00BF              NOP
  08030834  00BF              NOP
  08030836  00BF              NOP
  08030838  00BF              NOP
  0803083A  CB60              STR     R3, [R1,#(dword_40011014 - 0x40011008)]  ; XREF OUT: 0x40011014:dword_40011014
  0803083C  00BF              NOP
  0803083E  00BF              NOP
  08030840  00BF              NOP
  08030842  00BF              NOP
  08030844  8D60              STR     R5, [R1,#(dword_40011010 - 0x40011008)]  ; XREF OUT: 0x40011010:dword_40011010
  08030846  00BF              NOP
  08030848  00BF              NOP
  0803084A  8B60              STR     R3, [R1,#(dword_40011010 - 0x40011008)]  ; XREF OUT: 0x40011010:dword_40011010
  0803084C  00BF              NOP
  0803084E  00BF              NOP
  08030850  00BF              NOP
  08030852  00BF              NOP
  08030854  00BF              NOP
  08030856  00BF              NOP
  08030858  00BF              NOP
  0803085A  CB60              STR     R3, [R1,#(dword_40011014 - 0x40011008)]  ; XREF OUT: 0x40011014:dword_40011014
  0803085C  00BF              NOP
  0803085E  00BF              NOP
  08030860  00BF              NOP
  08030862  00BF              NOP
  08030864  CD60              STR     R5, [R1,#(dword_40011014 - 0x40011008)]  ; XREF OUT: 0x40011014:dword_40011014
  08030866  00BF              NOP
  08030868  00BF              NOP
  0803086A  8B60              STR     R3, [R1,#(dword_40011010 - 0x40011008)]  ; XREF OUT: 0x40011010:dword_40011010
  0803086C  00BF              NOP
  0803086E  00BF              NOP
  08030870  00BF              NOP
  08030872  00BF              NOP
  08030874  00BF              NOP
  08030876  00BF              NOP
  08030878  00BF              NOP
  0803087A  CB60              STR     R3, [R1,#(dword_40011014 - 0x40011008)]  ; XREF OUT: 0x40011014:dword_40011014
  0803087C  00BF              NOP
  0803087E  00BF              NOP
  08030880  00BF              NOP
  08030882  00BF              NOP
  08030884  CD60              STR     R5, [R1,#(dword_40011014 - 0x40011008)]  ; XREF OUT: 0x40011014:dword_40011014
  08030886  00BF              NOP
  08030888  00BF              NOP
  0803088A  8B60              STR     R3, [R1,#(dword_40011010 - 0x40011008)]  ; XREF OUT: 0x40011010:dword_40011010
  0803088C  00BF              NOP
  0803088E  00BF              NOP
  08030890  00BF              NOP
  08030892  00BF              NOP
  08030894  00BF              NOP
  08030896  00BF              NOP
  08030898  00BF              NOP
  0803089A  CB60              STR     R3, [R1,#(dword_40011014 - 0x40011008)]  ; XREF OUT: 0x40011014:dword_40011014
  0803089C  00BF              NOP
  0803089E  00BF              NOP
  080308A0  00BF              NOP
  080308A2  00BF              NOP
  080308A4  CD60              STR     R5, [R1,#(dword_40011014 - 0x40011008)]  ; XREF OUT: 0x40011014:dword_40011014
  080308A6  00BF              NOP
  080308A8  00BF              NOP
  080308AA  8B60              STR     R3, [R1,#(dword_40011010 - 0x40011008)]  ; XREF OUT: 0x40011010:dword_40011010
  080308AC  00BF              NOP
  080308AE  00BF              NOP
  080308B0  00BF              NOP
  080308B2  00BF              NOP
  080308B4  00BF              NOP
  080308B6  00BF              NOP
  080308B8  00BF              NOP
  080308BA  CB60              STR     R3, [R1,#(dword_40011014 - 0x40011008)]  ; XREF OUT: 0x40011014:dword_40011014
  080308BC  00BF              NOP
  080308BE  00BF              NOP
  080308C0  00BF              NOP
  080308C2  00BF              NOP
  080308C4  CD60              STR     R5, [R1,#(dword_40011014 - 0x40011008)]  ; XREF OUT: 0x40011014:dword_40011014
  080308C6  00BF              NOP
  080308C8  00BF              NOP
  080308CA  8B60              STR     R3, [R1,#(dword_40011010 - 0x40011008)]  ; XREF OUT: 0x40011010:dword_40011010
  080308CC  00BF              NOP
  080308CE  00BF              NOP
  080308D0  00BF              NOP
  080308D2  00BF              NOP
  080308D4  00BF              NOP
  080308D6  00BF              NOP
  080308D8  00BF              NOP
  080308DA  CB60              STR     R3, [R1,#(dword_40011014 - 0x40011008)]  ; XREF OUT: 0x40011014:dword_40011014
  080308DC  00BF              NOP
  080308DE  00BF              NOP
  080308E0  00BF              NOP
  080308E2  00BF              NOP
loc_80308E4:
  ; XREF IN: 0x080308E8(Code_Near_Jump)
  080308E4  0868              LDR     R0, [R1]  ; XREF OUT: 0x40011008:dword_40011008
  080308E6  8005              LSLS    R0, R0, #0x16
  080308E8  FCD5              BPL     loc_80308E4  ; XREF OUT: 0x080308E4:loc_80308E4
  080308EA  8B60              STR     R3, [R1,#(dword_40011010 - 0x40011008)]  ; XREF OUT: 0x40011010:dword_40011010
  080308EC  00BF              NOP
  080308EE  00BF              NOP
  080308F0  00BF              NOP
  080308F2  00BF              NOP
  080308F4  00BF              NOP
  080308F6  00BF              NOP
  080308F8  CB60              STR     R3, [R1,#(dword_40011014 - 0x40011008)]  ; XREF OUT: 0x40011014:dword_40011014
  080308FA  00BF              NOP
  080308FC  00BF              NOP
  080308FE  00BF              NOP
  08030900  00BF              NOP
loc_8030902:
  ; XREF IN: 0x08030906(Code_Near_Jump)
  08030902  0868              LDR     R0, [R1]  ; XREF OUT: 0x40011008:dword_40011008
  08030904  8005              LSLS    R0, R0, #0x16
  08030906  FCD4              BMI     loc_8030902  ; XREF OUT: 0x08030902:loc_8030902
  08030908  0868              LDR     R0, [R1]  ; XREF OUT: 0x40011008:dword_40011008
  0803090A  C004              LSLS    R0, R0, #0x13
  0803090C  48BF              IT MI
  0803090E  0124              MOVMI   R4, #1
  08030910  8B60              STR     R3, [R1,#(dword_40011010 - 0x40011008)]  ; XREF OUT: 0x40011010:dword_40011010
  08030912  00BF              NOP
  08030914  00BF              NOP
  08030916  00BF              NOP
  08030918  00BF              NOP
  0803091A  00BF              NOP
  0803091C  00BF              NOP
  0803091E  6000              LSLS    R0, R4, #1
  08030920  CB60              STR     R3, [R1,#(dword_40011014 - 0x40011008)]  ; XREF OUT: 0x40011014:dword_40011014
  08030922  00BF              NOP
  08030924  00BF              NOP
  08030926  00BF              NOP
  08030928  00BF              NOP
  0803092A  0C68              LDR     R4, [R1]  ; XREF OUT: 0x40011008:dword_40011008
  0803092C  E404              LSLS    R4, R4, #0x13
  0803092E  48BF              IT MI
  08030930  40F00100          ORRMI.W R0, R0, #1
  08030934  8B60              STR     R3, [R1,#(dword_40011010 - 0x40011008)]  ; XREF OUT: 0x40011010:dword_40011010
  08030936  00BF              NOP
  08030938  00BF              NOP
  0803093A  00BF              NOP
  0803093C  00BF              NOP
  0803093E  00BF              NOP
  08030940  00BF              NOP
  08030942  4000              LSLS    R0, R0, #1
  08030944  CB60              STR     R3, [R1,#(dword_40011014 - 0x40011008)]  ; XREF OUT: 0x40011014:dword_40011014
  08030946  00BF              NOP
  08030948  00BF              NOP
  0803094A  00BF              NOP
  0803094C  00BF              NOP
  0803094E  0C68              LDR     R4, [R1]  ; XREF OUT: 0x40011008:dword_40011008
  08030950  E404              LSLS    R4, R4, #0x13
  08030952  48BF              IT MI
  08030954  40F00100          ORRMI.W R0, R0, #1
  08030958  8B60              STR     R3, [R1,#(dword_40011010 - 0x40011008)]  ; XREF OUT: 0x40011010:dword_40011010
  0803095A  00BF              NOP
  0803095C  00BF              NOP
  0803095E  00BF              NOP
  08030960  00BF              NOP
  08030962  00BF              NOP
  08030964  00BF              NOP
  08030966  4000              LSLS    R0, R0, #1
  08030968  CB60              STR     R3, [R1,#(dword_40011014 - 0x40011008)]  ; XREF OUT: 0x40011014:dword_40011014
  0803096A  00BF              NOP
  0803096C  00BF              NOP
  0803096E  00BF              NOP
  08030970  00BF              NOP
  08030972  0C68              LDR     R4, [R1]  ; XREF OUT: 0x40011008:dword_40011008
  08030974  E404              LSLS    R4, R4, #0x13
  08030976  48BF              IT MI
  08030978  40F00100          ORRMI.W R0, R0, #1
  0803097C  8B60              STR     R3, [R1,#(dword_40011010 - 0x40011008)]  ; XREF OUT: 0x40011010:dword_40011010
  0803097E  00BF              NOP
  08030980  00BF              NOP
  08030982  00BF              NOP
  08030984  00BF              NOP
  08030986  00BF              NOP
  08030988  00BF              NOP
  0803098A  4000              LSLS    R0, R0, #1
  0803098C  CB60              STR     R3, [R1,#(dword_40011014 - 0x40011008)]  ; XREF OUT: 0x40011014:dword_40011014
  0803098E  00BF              NOP
  08030990  00BF              NOP
  08030992  00BF              NOP
  08030994  00BF              NOP
  08030996  0C68              LDR     R4, [R1]  ; XREF OUT: 0x40011008:dword_40011008
  08030998  E404              LSLS    R4, R4, #0x13
  0803099A  48BF              IT MI
  0803099C  40F00100          ORRMI.W R0, R0, #1
  080309A0  8B60              STR     R3, [R1,#(dword_40011010 - 0x40011008)]  ; XREF OUT: 0x40011010:dword_40011010
  080309A2  00BF              NOP
  080309A4  00BF              NOP
  080309A6  00BF              NOP
  080309A8  00BF              NOP
  080309AA  00BF              NOP
  080309AC  00BF              NOP
  080309AE  4000              LSLS    R0, R0, #1
  080309B0  CB60              STR     R3, [R1,#(dword_40011014 - 0x40011008)]  ; XREF OUT: 0x40011014:dword_40011014
  080309B2  00BF              NOP
  080309B4  00BF              NOP
  080309B6  00BF              NOP
  080309B8  00BF              NOP
  080309BA  0C68              LDR     R4, [R1]  ; XREF OUT: 0x40011008:dword_40011008
  080309BC  E404              LSLS    R4, R4, #0x13
  080309BE  48BF              IT MI
  080309C0  40F00100          ORRMI.W R0, R0, #1
  080309C4  8B60              STR     R3, [R1,#(dword_40011010 - 0x40011008)]  ; XREF OUT: 0x40011010:dword_40011010
  080309C6  00BF              NOP
  080309C8  00BF              NOP
  080309CA  00BF              NOP
  080309CC  00BF              NOP
  080309CE  00BF              NOP
  080309D0  00BF              NOP
  080309D2  4000              LSLS    R0, R0, #1
  080309D4  CB60              STR     R3, [R1,#(dword_40011014 - 0x40011008)]  ; XREF OUT: 0x40011014:dword_40011014
  080309D6  00BF              NOP
  080309D8  00BF              NOP
  080309DA  00BF              NOP
  080309DC  00BF              NOP
  080309DE  0C68              LDR     R4, [R1]  ; XREF OUT: 0x40011008:dword_40011008
  080309E0  E404              LSLS    R4, R4, #0x13
  080309E2  48BF              IT MI
  080309E4  40F00100          ORRMI.W R0, R0, #1
  080309E8  8B60              STR     R3, [R1,#(dword_40011010 - 0x40011008)]  ; XREF OUT: 0x40011010:dword_40011010
  080309EA  00BF              NOP
  080309EC  00BF              NOP
  080309EE  00BF              NOP
  080309F0  00BF              NOP
  080309F2  00BF              NOP
  080309F4  00BF              NOP
  080309F6  4000              LSLS    R0, R0, #1
  080309F8  CB60              STR     R3, [R1,#(dword_40011014 - 0x40011008)]  ; XREF OUT: 0x40011014:dword_40011014
  080309FA  00BF              NOP
  080309FC  00BF              NOP
  080309FE  00BF              NOP
  08030A00  00BF              NOP
  08030A02  0C68              LDR     R4, [R1]  ; XREF OUT: 0x40011008:dword_40011008
  08030A04  E404              LSLS    R4, R4, #0x13
  08030A06  48BF              IT MI
  08030A08  40F00100          ORRMI.W R0, R0, #1
  08030A0C  8B60              STR     R3, [R1,#(dword_40011010 - 0x40011008)]  ; XREF OUT: 0x40011010:dword_40011010
  08030A0E  00BF              NOP
  08030A10  00BF              NOP
  08030A12  00BF              NOP
  08030A14  00BF              NOP
  08030A16  00BF              NOP
  08030A18  00BF              NOP
  08030A1A  4000              LSLS    R0, R0, #1
  08030A1C  CB60              STR     R3, [R1,#(dword_40011014 - 0x40011008)]  ; XREF OUT: 0x40011014:dword_40011014
  08030A1E  00BF              NOP
  08030A20  00BF              NOP
  08030A22  00BF              NOP
  08030A24  00BF              NOP
  08030A26  0C68              LDR     R4, [R1]  ; XREF OUT: 0x40011008:dword_40011008
  08030A28  E404              LSLS    R4, R4, #0x13
  08030A2A  48BF              IT MI
  08030A2C  40F00100          ORRMI.W R0, R0, #1
  08030A30  8B60              STR     R3, [R1,#(dword_40011010 - 0x40011008)]  ; XREF OUT: 0x40011010:dword_40011010
  08030A32  00BF              NOP
  08030A34  00BF              NOP
  08030A36  00BF              NOP
  08030A38  00BF              NOP
  08030A3A  00BF              NOP
  08030A3C  00BF              NOP
  08030A3E  4000              LSLS    R0, R0, #1
  08030A40  CB60              STR     R3, [R1,#(dword_40011014 - 0x40011008)]  ; XREF OUT: 0x40011014:dword_40011014
  08030A42  00BF              NOP
  08030A44  00BF              NOP
  08030A46  00BF              NOP
  08030A48  00BF              NOP
  08030A4A  0C68              LDR     R4, [R1]  ; XREF OUT: 0x40011008:dword_40011008
  08030A4C  E404              LSLS    R4, R4, #0x13
  08030A4E  48BF              IT MI
  08030A50  40F00100          ORRMI.W R0, R0, #1
  08030A54  8B60              STR     R3, [R1,#(dword_40011010 - 0x40011008)]  ; XREF OUT: 0x40011010:dword_40011010
  08030A56  00BF              NOP
  08030A58  00BF              NOP
  08030A5A  00BF              NOP
  08030A5C  00BF              NOP
  08030A5E  00BF              NOP
  08030A60  00BF              NOP
  08030A62  4000              LSLS    R0, R0, #1
  08030A64  CB60              STR     R3, [R1,#(dword_40011014 - 0x40011008)]  ; XREF OUT: 0x40011014:dword_40011014
  08030A66  00BF              NOP
  08030A68  00BF              NOP
  08030A6A  00BF              NOP
  08030A6C  00BF              NOP
  08030A6E  0C68              LDR     R4, [R1]  ; XREF OUT: 0x40011008:dword_40011008
  08030A70  E404              LSLS    R4, R4, #0x13
  08030A72  48BF              IT MI
  08030A74  40F00100          ORRMI.W R0, R0, #1
  08030A78  8B60              STR     R3, [R1,#(dword_40011010 - 0x40011008)]  ; XREF OUT: 0x40011010:dword_40011010
  08030A7A  00BF              NOP
  08030A7C  00BF              NOP
  08030A7E  00BF              NOP
  08030A80  00BF              NOP
  08030A82  00BF              NOP
  08030A84  00BF              NOP
  08030A86  4000              LSLS    R0, R0, #1
  08030A88  CB60              STR     R3, [R1,#(dword_40011014 - 0x40011008)]  ; XREF OUT: 0x40011014:dword_40011014
  08030A8A  00BF              NOP
  08030A8C  00BF              NOP
  08030A8E  00BF              NOP
  08030A90  00BF              NOP
  08030A92  0C68              LDR     R4, [R1]  ; XREF OUT: 0x40011008:dword_40011008
  08030A94  E404              LSLS    R4, R4, #0x13
  08030A96  48BF              IT MI
  08030A98  40F00100          ORRMI.W R0, R0, #1
  08030A9C  8B60              STR     R3, [R1,#(dword_40011010 - 0x40011008)]  ; XREF OUT: 0x40011010:dword_40011010
  08030A9E  00BF              NOP
  08030AA0  00BF              NOP
  08030AA2  00BF              NOP
  08030AA4  00BF              NOP
  08030AA6  00BF              NOP
  08030AA8  00BF              NOP
  08030AAA  CB60              STR     R3, [R1,#(dword_40011014 - 0x40011008)]  ; XREF OUT: 0x40011014:dword_40011014
  08030AAC  00BF              NOP
  08030AAE  00BF              NOP
  08030AB0  00BF              NOP
  08030AB2  00BF              NOP
  08030AB4  8A60              STR     R2, [R1,#(dword_40011010 - 0x40011008)]  ; XREF OUT: 0x40011010:dword_40011010
  08030AB6  30BC              POP     {R4,R5}
  08030AB8  7047              BX      LR
